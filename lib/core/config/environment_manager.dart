import 'package:bookie_buddy_web/core/constants/app_storage_keys.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/baseurl.dart';
import 'package:bookie_buddy_web/core/pwa/pwa_update_service.dart';
import 'package:bookie_buddy_web/utils/shared_preference_helper.dart';
import 'package:dio/dio.dart';

/// Runtime base URL override for development builds. Production builds
/// never read or write the override.
///
/// Registered in DI with the app's shared [Dio]; resolve it via
/// `getIt<EnvironmentManager>()`.
class EnvironmentManager {
  const EnvironmentManager({
    required Dio dio,
    required SharedPreferenceHelper prefs,
  }) : _dio = dio,
       _prefs = prefs;

  final Dio _dio;
  final SharedPreferenceHelper _prefs;

  static const _key = AppStorageKeys.devBaseUrlType;

  /// Applies the stored override, if any. Call once after `DioClient.init`.
  void applyOverride() {
    if (kIsProduction) return; // hard guard — prod builds never touch this

    final type = AppBaseUrlType.fromStoreKey(_prefs.instance.getString(_key));
    if (type != null) _dio.options.baseUrl = type.baseUrl;
  }

  String get current => _dio.options.baseUrl;

  /// Wipes stored data (session included), saves [type] and reloads the
  /// page so every in-memory state starts fresh against the new server.
  /// Log the user out before calling this.
  Future<void> switchTo(AppBaseUrlType type) async {
    if (kIsProduction) return;

    // Clears everything, including the saved URL — so set it afterwards.
    await _prefs.clearAll();
    await _prefs.instance.setString(_key, type.storeKey);
    _dio.options.baseUrl = type.baseUrl;

    PwaUpdateService.reload();
  }
}
