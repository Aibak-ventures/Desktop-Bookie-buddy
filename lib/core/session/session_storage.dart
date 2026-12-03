import 'dart:convert';
import 'dart:developer';

import 'package:bookie_buddy_web/core/constants/app_storage_keys.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/shared_preference_helper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the session tokens. Tokens live in [FlutterSecureStorage]
/// (encrypted with WebCrypto on web) and are cached in memory so reads stay
/// synchronous. The expiry time is not secret and stays in prefs.
class SessionStorage {
  SessionStorage(this._preferences, this._secureStorage);

  final SharedPreferenceHelper _preferences;
  final FlutterSecureStorage _secureStorage;

  String? _accessToken;
  String? _refreshToken;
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

  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;

  bool get hasTokens =>
      (_accessToken?.isNotEmpty ?? false) &&
      (_refreshToken?.isNotEmpty ?? false);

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
  Future<void> init() async {
    _loadTokenExpiry();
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

  /// Clears the session from memory and from both stores (prefs too, in
  /// case a legacy copy was never migrated).
  Future<void> clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    _tokenExpiryTime = null;
    await Future.wait([
      for (final key in _tokenKeys) ...[
        _secureStorage.delete(key: key),
        _prefs.remove(key),
      ],
      _prefs.remove(AppStorageKeys.tokenExpiry),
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
