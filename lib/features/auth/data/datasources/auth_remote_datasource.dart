import 'dart:developer';
import 'dart:io';

import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/api_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/auth_endpoints.dart';
import 'package:bookie_buddy_web/core/session/session_storage.dart';
import 'package:bookie_buddy_web/core/session/token_refresh_manager.dart';
import 'package:bookie_buddy_web/features/auth/data/models/auth_tokens_model.dart';
import 'package:bookie_buddy_web/utils/shared_preference_helper.dart';
import 'package:dio/dio.dart';

class AuthRemoteDatasource {
  final Dio _dio;
  final SharedPreferenceHelper _prefs;
  final TokenRefreshManager _tokenRefreshManager;
  final SessionStorage _sessionStorage;

  AuthEndpoints get _endpoint => ApiEndpoints.auth;

  AuthRemoteDatasource({
    required Dio dio,
    required SharedPreferenceHelper prefs,
    required TokenRefreshManager tokenRefreshManager,
    required SessionStorage sessionStorage,
  }) : _dio = dio,
       _prefs = prefs,
       _tokenRefreshManager = tokenRefreshManager,
       _sessionStorage = sessionStorage;

  Future<CustomResponseModel> userLogin({
    required String phone,
    required String password,
    String? fcmToken,
  }) async {
    try {
      await clearUserSession();
      log('Attempting login for phone: $phone and fcmToken: $fcmToken');
      // Clone the Dio instance and clear its interceptors
      // Own options copy: clone() shares the options object, so setting
      // validateStatus on it would change the app's main Dio as well.
      final dio = _dio.clone(
        options: _dio.options.copyWith(validateStatus: (_) => true),
      )..interceptors.clear();
      final response = await dio.post(
        _endpoint.login,
        data: {
          'phone': phone,
          'password': password,
          if (fcmToken != null) 'device_token': fcmToken, //optional
          if (fcmToken != null) 'platform': Platform.operatingSystem,
        },
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      rethrow;
    }
  }

  /// This function clears the user session by performing logout operations.
  /// It clears shared preferences, resets application dependencies,
  /// disposes the profile controller, and empties the image cache.
  /// Any exceptions during these operations are logged.
  Future<void> clearUserSession() async {
    // Perform logout operation
    try {
      await _sessionStorage.clearTokens();
      await _prefs.clearShopId();
      _tokenRefreshManager.stopProactiveRefresh();
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
    }
  }

  Future<CustomResponseModel> secretLogin(String password) async {
    try {
      final response = await _dio.post(
        _endpoint.walletLogin,
        data: {'password': password},
      );

      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      rethrow;
    }
  }

  Future<CustomResponseModel> changeAccountPassword({
    required String oldPassword,
    required String newPassword,
    required bool logoutFromAllDevices,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.changePassword,
        data: {
          'old_password': oldPassword,
          'new_password': newPassword,
          'logout_from_all_devices': logoutFromAllDevices,
        },
      );
      return CustomResponseModel.fromJson(response.data);
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      throw e.toString();
    }
  }

  Future<CustomResponseModel> changeSecretPassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final response = await _dio.post(
        _endpoint.changeSecondaryPassword,
        data: {
          'old_secondary_password': oldPassword,
          'new_secondary_password': newPassword,
        },
      );

      return CustomResponseModel.fromJson(response.data);
      // if (response.statusCode == 400) {
      //   throw response.data['error'] ??
      //       'Failed to change secret password, try again';
      // }
      // if (response.statusCode != 200) {
      //   final errorData = response.data;
      //   throw errorData['message'] ??
      //       'Failed to change secret password, try again';
      // }
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      rethrow;
    }
  }

  /// Asks the API for a new access token.
  ///
  /// [refreshToken] goes in the body when held (header mode, or a
  /// header-mode session being swapped for cookies). Without it the body is
  /// empty and the browser sends the HttpOnly `bb_refresh` cookie.
  /// Returns null when the response carries no session.
  Future<AuthTokensModel?> refreshToken({required String? refreshToken}) async {
    try {
      final response = await _dio.post(
        _endpoint.refresh,
        data: {if (refreshToken != null) 'refresh': refreshToken},
      );
      log('status code for refresh token api: ${response.statusCode}');
      final body = response.data;
      if (response.statusCode != 200 || body is! Map<String, dynamic>) {
        return null;
      }
      // The refresh endpoint answers with a flat body ({access} or
      // {access_expires_at, csrf_token}), not the standard envelope. Accept
      // the envelope too, in case the API starts wrapping it.
      final data = body['data'];
      // Never log the response body: in header mode it holds the token.
      return AuthTokensModel.fromJson(
        data is Map<String, dynamic> ? data : body,
      );
    } on DioException catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      if (e.type == DioExceptionType.connectionTimeout) {
        throw 'Request timeout. Please check your connection and try again.';
      }
      return null;
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      return null;
    }
  }

  /// Ends this device's session on the API: blacklists the refresh token
  /// ([refreshToken] in the body, or the `bb_refresh` cookie) and clears the
  /// auth cookies, which the app can't delete itself.
  Future<void> logout({required String? refreshToken}) async {
    await _dio.post(
      _endpoint.logout,
      data: {if (refreshToken != null) 'refresh': refreshToken},
    );
  }
}
