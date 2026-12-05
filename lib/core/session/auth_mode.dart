import 'package:flutter/foundation.dart';

/// How the session is carried to the API.
///
/// - [header]: tokens come back in the response body, are kept in secure
///   storage and sent as `Authorization: Bearer`. Same as the mobile app.
/// - [cookie]: the API keeps the tokens in HttpOnly cookies that the browser
///   sends by itself; the app never sees them. Needs the page and the API on
///   the same site, so it is used only for the hosted web app.
///
/// See docs/secure_token_storage_plan.md.
enum AuthMode {
  header,
  cookie;

  bool get isCookie => this == cookie;

  /// Site that both the web app and the API must belong to for cookie mode.
  static const _cookieSite = 'bookiebuddy.in';

  /// Cookie mode only on web, when the page and [apiBaseUrl] are the same
  /// site: both HTTPS hosts under [_cookieSite], or both `localhost` (any
  /// port; browsers treat it as secure, so local testing works). Anything
  /// else (IPs, `127.0.0.1` vs `localhost`, other domains) is cross-site,
  /// where browsers block the cookies, so it falls back to [header].
  static AuthMode resolve(String apiBaseUrl) {
    if (!kIsWeb) return header;
    final api = Uri.tryParse(apiBaseUrl);
    if (api == null) return header;
    final page = Uri.base;
    final sameSite =
        (_isLocalhost(page) && _isLocalhost(api)) ||
        (_isOnCookieSite(page) && _isOnCookieSite(api));
    return sameSite ? cookie : header;
  }

  static bool _isLocalhost(Uri uri) => uri.host == 'localhost';

  static bool _isOnCookieSite(Uri uri) =>
      uri.scheme == 'https' &&
      (uri.host == _cookieSite || uri.host.endsWith('.$_cookieSite'));
}
