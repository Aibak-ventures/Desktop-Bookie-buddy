# Secure Token Storage Plan

How the web app stores and sends auth tokens, and how we move to a safer setup without breaking the mobile app.

- Web app: `https://app.bookiebuddy.in`
- API: `https://flutter.bookiebuddy.in` (Django backend, `booking-buddy-backend`)
- These are different origins, but the same site, because both are under `bookiebuddy.in`.

---

## Problem

Before phase 1, `SessionStorage` saved the access and refresh tokens in `SharedPreferences`. On web that is **plain `localStorage`**. Anyone with DevTools could read them, and so could any injected script (XSS) or compromised JS dependency. The refresh token is long-lived, so a stolen one means the session is lost for a long time.

## Goal

1. **Phase 1 (app only):** stop storing tokens as plain text.
2. **Phase 2 (backend + app):** in production web, keep tokens out of JavaScript completely by using `HttpOnly` cookies.
3. The mobile app (and any other API client) must keep working throughout.

---

## Phase 1: Secure storage (app only), done

### What changed

- Added `flutter_secure_storage`.
- `SessionStorage` keeps the tokens in `FlutterSecureStorage`. On web, values are encrypted with WebCrypto (AES-GCM).
- The getters stay synchronous. Tokens are loaded once into memory by `SessionStorage.init()`, which is called in `main()` before `runApp`. Writes update both memory and secure storage.
- **Migration:** on first launch after the update, tokens still in `SharedPreferences` are copied into secure storage and then deleted from prefs, so users aren't logged out.
- The token expiry time stays in `SharedPreferences`, because it isn't secret.
- `SessionStorage` no longer imports `material_ui` (it only needed `debugPrint`).

### What it protects against, and what it doesn't

| Threat | Protected? |
| --- | --- |
| Someone browsing `localStorage` in DevTools or copying the storage dump | ✅ They only see encrypted values |
| A browser extension or tool reading `localStorage` as plain text | ✅ Mostly |
| XSS or a malicious script running inside the page | ❌ The key is also in the browser, and the token is visible in the `Authorization` header |
| The token showing in the DevTools Network tab | ❌ Nothing can hide that from the device's own user |

So phase 1 is a hardening step, not the final fix.

### Effect on other clients

None. The backend isn't changed.

---

## Phase 2: HttpOnly cookies (backend + app)

### Idea

The backend puts the tokens in cookies marked `HttpOnly; Secure; SameSite=Lax`. The browser stores them and attaches them to API requests automatically. JavaScript, and therefore Flutter, **can never read them**, so XSS can't steal them.

### Golden rule: add, don't replace

The backend must keep supporting the current header flow. Cookie support is added alongside it.

| Client | Sends the token by | Gets tokens from |
| --- | --- | --- |
| Mobile app (any version already installed) | `Authorization: Bearer` header | Response body |
| Web, production (`app.bookiebuddy.in`) | Cookie (automatic) | `Set-Cookie` only |
| Web, localhost / dev / other domains | `Authorization` header (fallback) | Response body, kept in secure storage (phase 1) |

The web app tells the backend which mode it wants with a header, for example `X-Auth-Mode: cookie`. Without that header the backend behaves exactly as it does today, so mobile isn't affected. Dart's mobile HTTP clients also ignore `Set-Cookie` unless a cookie jar is added on purpose.

### Why localhost and dev need the fallback

`localhost` → `flutter.bookiebuddy.in` is **cross-site**. Safari blocks third-party cookies, and Chrome is restricting them. Cookie mode would fail there, so:

- the app turns cookie mode on only when the page's site matches the API's site (both under `bookiebuddy.in`), and uses header mode otherwise;
- or you can run the backend locally (localhost ↔ localhost counts as same-site);
- or you can use dev subdomains such as `dev-app.bookiebuddy.in` ↔ `dev-api.bookiebuddy.in`.

### Backend changes (`booking-buddy-backend`)

1. **Login** (`authentication/api/v1/views/user_authentication.py`): when `X-Auth-Mode: cookie` is sent, set:
   - `bb_access`: `HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=<access lifetime>`
   - `bb_refresh`: `HttpOnly; Secure; SameSite=Lax; Path=/<refresh endpoint path>; Max-Age=<refresh lifetime>`. With this path the refresh token is only sent to the refresh endpoint.
   - The response body leaves out the tokens and returns `access_expires_at` instead.
   - Leave `Domain` unset (host-only on `flutter.bookiebuddy.in`). The cookie only needs to reach the API.
2. **Refresh** (`authentication/refresh_token.py`): read the refresh token from the body **or** the `bb_refresh` cookie. In cookie mode, rotate both cookies. Check whether `SIMPLE_JWT` rotation and blacklist are enabled.
3. **Authentication class:** a subclass of `JWTAuthentication` that uses the `Authorization` header if present, otherwise the `bb_access` cookie. Register it in `REST_FRAMEWORK.DEFAULT_AUTHENTICATION_CLASSES`.
4. **Logout endpoint:** blacklist the refresh token and delete both cookies (same `Path` values). The app can't delete HttpOnly cookies itself.
5. **CORS** (`ERP/settings.py`): `CORS_ALLOW_ALL_ORIGINS = True` together with `CORS_ALLOW_CREDENTIALS = True` **must be fixed before cookies go live**. Together they let any website make logged-in requests. Switch to `CORS_ALLOWED_ORIGINS` (`https://app.bookiebuddy.in` plus dev origins from the environment). Add `x-auth-mode` and `x-csrftoken` to `CORS_ALLOW_HEADERS`.
6. **CSRF:** once the browser sends cookies automatically, cross-site requests can trigger actions. `SameSite=Lax` blocks most of this (both domains are same-site, but other sites aren't). For defence in depth, add a double-submit token: a non-HttpOnly `bb_csrf` cookie whose value the app copies into an `X-CSRFToken` header on unsafe methods, and the backend checks that they match. This is only needed when the request was authenticated by cookie.
7. **Secure-action / step-up auth** and any other endpoint that reads tokens itself (search for `META['HTTP_AUTHORIZATION']`) must also accept the cookie.
8. **Tests:** login, refresh and logout in both modes, a mobile-style header-only request, CORS preflight with credentials, and rejection on CSRF mismatch.

### App changes (this repo)

1. `DioClient` (web): `BrowserHttpClientAdapter()..withCredentials = true` when in cookie mode (web interop via the conditional import on `dart.library.js_interop`).
2. A small `AuthMode` decision: cookie mode if web **and** the page host and the API host share the same main domain; header mode otherwise. Keep it in `core/session/`.
3. `SessionStorage`, cookie mode: store no tokens. Keep `access_expires_at` and an `isLoggedIn` flag (in prefs). Header mode: as in phase 1.
4. `AuthInterceptor`: skip the `Authorization` header in cookie mode, add `X-Auth-Mode: cookie` and the CSRF header, and decide whether a refresh is possible from the `isLoggedIn` flag instead of the refresh-token string.
5. `AuthRepositoryImpl.refreshToken` / the datasource: in cookie mode, send an empty body (the cookie travels on its own) and read `access_expires_at`.
6. Logout: call the backend logout endpoint, then clear local state.
7. Splash: decide "logged in" from the flag, then check by calling the user endpoint. A 401 sends the user to login.
8. `EnvironmentManager.switchTo`: also call logout so the cookies are cleared.

### Implementation status (app)

Done. How it works in this repo:

- `AuthMode.resolve` (`lib/core/session/auth_mode.dart`) picks cookie mode only on web when the page and the API are the same site: both HTTPS hosts under `bookiebuddy.in`, or both `localhost` (any port, which makes local testing possible). Anything else uses header mode.
- `main()` resolves the mode after the dev base-URL override, passes it to `SessionStorage.init`, and calls `DioClient.applyAuthMode`. In cookie mode that adds `X-Auth-Mode: cookie` and turns on `withCredentials` for the API's Dio (its clones and the retry Dio too). `DioClient.newDio()`, used for files on other hosts, never sends credentials.
- `AuthInterceptor` sends `Authorization` whenever an access token is held, and `X-CSRFToken` on unsafe methods in cookie mode. It reads both fresh for retries after a refresh. Login state is `SessionStorage.hasSession`.
- Login and refresh are parsed with `AuthTokensModel`. Tokens in the body are stored as before; a cookie-mode answer (`access_expires_at` + `csrf_token`) is stored with `saveCookieSession`, which also deletes any stored tokens.
- **Moving existing web users:** a header-mode session already on the device keeps working. Its first refresh sends the stored refresh token with `X-Auth-Mode: cookie`, the API answers with cookies, and the stored tokens are deleted.
- **If the backend isn't deployed yet:** it ignores `X-Auth-Mode` and returns tokens, so the app just keeps using header mode.
- **Logout:** `AuthRepositoryImpl.clearSession` calls `POST /api/token/logout/` (best effort), then clears local state.

### Rollout order

1. Deploy the backend with both modes (no app change yet, so nothing changes for anyone).
2. Fix CORS to an allow-list, and check that mobile and the current web app still work.
3. Release the web app with cookie mode for `app.bookiebuddy.in`.
4. Watch the logs for 401s and refresh failures. You can switch back by turning cookie mode off in the app; the backend still supports headers.

---

## Things to keep in mind

- **XSS is still possible** even with cookies: injected code can make requests *as* the user while the page is open. It just can't steal the token and use it somewhere else. Keep the CSP strict and dependencies audited.
- **Expiry:** in cookie mode the app can't decode the JWT, so the backend must return `access_expires_at`, or the app relies only on 401 → refresh.
- **Several tabs:** cookies are shared between tabs automatically. That's an improvement over each tab refreshing on its own.
- **PWA / service worker:** make sure API requests aren't cached by the service worker.
- **Secure context:** `flutter_secure_storage` on web needs HTTPS or `localhost`. Plain `http://<LAN-IP>` dev runs will fail to encrypt.
- **Clearing site data / private mode** logs the user out. That's the same as today.
