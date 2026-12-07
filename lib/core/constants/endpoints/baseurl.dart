import 'package:bookie_buddy_web/core/config/dev_config.dart';
import 'package:flutter/foundation.dart';

const String _localBaseUrl = 'http://localhost:8000';
const String _stagingBaseUrl = 'http://13.203.220.17';
const String _devBaseUrl = 'https://dev.bookiebuddy.in';
const String _prodBaseUrl = 'https://flutter.bookiebuddy.in';

const bool kIsProduction = DevConfig.isProduction;

/// Whether the app is running in development environment
const bool kIsDevelopment = !kIsProduction;

/// Compile-time default: the `BASE_URL` dart-define when given, otherwise
/// prod on production builds and local on development builds. At runtime,
/// read `DioClient.currentBaseUrl` instead — development builds can override
/// it via `EnvironmentManager`.
const String baseUrl = DevConfig.baseUrlOverride != ''
    ? DevConfig.baseUrlOverride
    : kIsProduction
    ? _prodBaseUrl
    : kDebugMode
    ? _localBaseUrl
    : _devBaseUrl;

/// Base URLs selectable at runtime from the dev URL switcher.
enum AppBaseUrlType {
  prod('prod', _prodBaseUrl),
  dev('dev', _devBaseUrl),
  staging('staging', _stagingBaseUrl),
  local('local', _localBaseUrl);

  final String storeKey;
  final String baseUrl;

  const AppBaseUrlType(this.storeKey, this.baseUrl);

  static AppBaseUrlType? fromStoreKey(String? key) {
    for (final t in values) {
      if (t.storeKey == key) return t;
    }
    return null;
  }

  static AppBaseUrlType? fromBaseUrl(String url) {
    for (final t in values) {
      if (t.baseUrl == url) return t;
    }
    return null;
  }
}
