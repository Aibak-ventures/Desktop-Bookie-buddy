import 'dart:convert';
import 'dart:developer';

import 'package:bookie_buddy_web/core/constants/app_storage_keys.dart';
import 'package:bookie_buddy_web/core/session/auth_mode.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/shared_preference_helper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the session.
///
/// - [AuthMode.header]: tokens live in [FlutterSecureStorage] (encrypted
///   with WebCrypto on web), cached in memory so reads stay synchronous.
/// - [AuthMode.cookie]: the API keeps the tokens in HttpOnly cookies. Only a
///   "has session" flag and the CSRF token are kept here (prefs).
///
/// The expiry time is not secret and stays in prefs in both modes.
class SessionStorage {
  SessionStorage(this._preferences, this._secureStorage);

  final SharedPreferenceHelper _preferences;
  final FlutterSecureStorage _secureStorage;

  AuthMode _authMode = AuthMode.header;
  String? _accessToken;
  String? _refreshToken;
  String? _csrfToken;
  bool _hasCookieSession = false;
  DateTime? _tokenExpiryTime;

  static const _tokenKeys = [
    AppStorageKeys.accessToken,
    AppStorageKeys.refreshToken,
  ];

  /// Refresh this long before the access token actually expires.
  static const _expiryBuffer = Duration(minutes: 7);

  /// Used when the access token carries no readable `exp` claim.
  static const _fallbackTokenLifetime = Duration(minutes: 30);

  SharedPreferences get _prefs => _preferences.instance;

  AuthMode get authMode => _authMode;

  /// Null in cookie mode, unless tokens from a header-mode session are still
  /// waiting to be exchanged for cookies by the first refresh.
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;

  /// Cookie mode only: sent back as `X-CSRFToken` on unsafe requests.
  String? get csrfToken => _csrfToken;

  bool get _hasTokens =>
      (_accessToken?.isNotEmpty ?? false) &&
      (_refreshToken?.isNotEmpty ?? false);

  /// Whether a user is logged in, as far as the app can tell. In cookie mode
  /// the cookies themselves are invisible, so the API has the final say
  /// (401 → refresh → login).
  bool get hasSession => _hasCookieSession || _hasTokens;

  bool get isTokenExpiringSoon {
    final expiry = _tokenExpiryTime;
    if (expiry == null) {
      log('Token expiry time is null, cannot check expiring soon');
      return false;
    }

    final now = DateTime.now();
    final refreshAt = expiry.subtract(_expiryBuffer);
    final isExpiring = now.isAfter(refreshAt);

    log(
      'Token is expiring soon: now = ${now.timeFormat()}, '
      'expiry - buffer = ${refreshAt.timeFormat()}, '
      'remaining = ${expiry.difference(now).inMinutes} min => $isExpiring',
    );

    return isExpiring;
  }

  /// Loads the session into memory. Moves any tokens left in
  /// SharedPreferences by older builds into secure storage first.
  /// Call once at startup, before anything reads [accessToken].
  ///
  /// In cookie mode, tokens left from a header-mode session are still
  /// loaded: the first refresh sends them once and gets cookies back, then
  /// [saveCookieSession] deletes them.
  Future<void> init(AuthMode authMode) async {
    _authMode = authMode;
    _loadTokenExpiry();
    _hasCookieSession = _prefs.getBool(AppStorageKeys.cookieSession) ?? false;
    _csrfToken = _prefs.getString(AppStorageKeys.csrfToken);
    try {
      await _migrateFromPreferences();
      _accessToken = await _secureStorage.read(key: AppStorageKeys.accessToken);
      _refreshToken = await _secureStorage.read(
        key: AppStorageKeys.refreshToken,
      );
    } catch (e, stack) {
      log('Failed to load tokens from secure storage: $e', stackTrace: stack);
    }
  }

  Future<void> saveTokens({String? accessToken, String? refreshToken}) async {
    try {
      if (accessToken != null) {
        _accessToken = accessToken;
        await _secureStorage.write(
          key: AppStorageKeys.accessToken,
          value: accessToken,
        );
        await _setTokenExpiry(
          _decodeExpiry(accessToken) ??
              DateTime.now().add(_fallbackTokenLifetime),
        );
      }
      if (refreshToken != null) {
        _refreshToken = refreshToken;
        await _secureStorage.write(
          key: AppStorageKeys.refreshToken,
          value: refreshToken,
        );
      }
    } catch (e, stack) {
      log('Failed to save tokens: $e', stackTrace: stack);
    }
  }

  /// Cookie mode: records a session after login or refresh. The tokens are
  /// in HttpOnly cookies, so any stored tokens are no longer needed.
  Future<void> saveCookieSession({
    required DateTime accessExpiresAt,
    required String csrfToken,
  }) async {
    _hasCookieSession = true;
    _csrfToken = csrfToken;
    await Future.wait([
      _prefs.setBool(AppStorageKeys.cookieSession, true),
      _prefs.setString(AppStorageKeys.csrfToken, csrfToken),
      _setTokenExpiry(accessExpiresAt),
      _deleteStoredTokens(),
    ]);
  }

  /// Clears the session from memory and from both stores (prefs too, in
  /// case a legacy copy was never migrated). HttpOnly cookies can only be
  /// cleared by the API's logout endpoint.
  Future<void> clearTokens() async {
    _hasCookieSession = false;
    _csrfToken = null;
    _tokenExpiryTime = null;
    await Future.wait([
      _deleteStoredTokens(),
      _prefs.remove(AppStorageKeys.cookieSession),
      _prefs.remove(AppStorageKeys.csrfToken),
      _prefs.remove(AppStorageKeys.tokenExpiry),
    ]);
  }

  Future<void> _deleteStoredTokens() async {
    _accessToken = null;
    _refreshToken = null;
    await Future.wait([
      for (final key in _tokenKeys) ...[
        _secureStorage.delete(key: key),
        _prefs.remove(key),
      ],
    ]);
  }

  Future<void> _migrateFromPreferences() async {
    for (final key in _tokenKeys) {
      final legacy = _prefs.getString(key);
      if (legacy == null) continue;
      await _secureStorage.write(key: key, value: legacy);
      await _prefs.remove(key);
      log('Migrated $key from SharedPreferences to secure storage');
    }
  }

  void _loadTokenExpiry() {
    final stored = _prefs.getString(AppStorageKeys.tokenExpiry);
    _tokenExpiryTime = stored == null ? null : DateTime.tryParse(stored);
  }

  Future<void> _setTokenExpiry(DateTime expiryTime) async {
    log('Token expiry time set to $expiryTime');
    _tokenExpiryTime = expiryTime;
    await _prefs.setString(
      AppStorageKeys.tokenExpiry,
      expiryTime.toIso8601String(),
    );
  }

  /// Reads the `exp` claim (seconds since epoch) from a JWT.
  static DateTime? _decodeExpiry(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload = json.decode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      if (payload is! Map<String, dynamic>) return null;

      final exp = (payload['exp'] as num?)?.toInt();
      return exp == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(exp * 1000);
    } catch (e) {
      log('Token decode error: $e');
      return null;
    }
  }
}
