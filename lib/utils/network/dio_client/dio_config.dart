import 'package:bookie_buddy_web/core/config/dev_config.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/baseurl.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/core/session/auth_mode.dart';
import 'package:bookie_buddy_web/core/session/session_storage.dart';
import 'package:bookie_buddy_web/utils/network/dio_client/auth_interceptor.dart';
import 'package:bookie_buddy_web/utils/shared_preference_helper.dart';
import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const _kFullNetworkLog = DevConfig.showFullNetworkLog;

class DioClient {
  /// A dio client with a base url and a auth interceptor
  /// The auth interceptor is responsible for adding the token to the request
  /// and for logging out the user when the token is invalid
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            headers: {'Accept': 'application/json'},
            validateStatus: (status) {
              if (status == null) return false;

              if (status == 401 || status >= 500) return false;
              return true;
            },
          ),
        )
        ..silenceCorsPreflightWarning()
        ..interceptors.addAll([
          AuthInterceptor(
            getIt<SessionStorage>(),
            getIt<SharedPreferenceHelper>(),
          ),
          if (kDebugMode)
            LogInterceptor(
              request: _kFullNetworkLog,
              requestHeader: _kFullNetworkLog,
              requestBody: _kFullNetworkLog,
              responseHeader: _kFullNetworkLog,
              responseBody: _kFullNetworkLog,
              error: true,
              logPrint: (obj) => debugPrint(obj.toString()),
            ),
        ]);

  /// The base URL in use — the compile-time default or a dev override.
  static String get currentBaseUrl => dio.options.baseUrl;

  /// Header that asks the API for cookie mode (see [AuthMode]).
  static const authModeHeader = 'X-Auth-Mode';

  /// Sets up [target] for [mode]. Cookie mode sends `X-Auth-Mode: cookie`
  /// and lets the browser attach the API's cookies (`withCredentials`).
  /// Applies to clones of [target] too, as they share its adapter.
  ///
  /// Only for clients of our API: [newDio] (file uploads and downloads on
  /// other hosts) must not send credentials.
  static void applyAuthMode(Dio target, AuthMode mode) {
    if (!mode.isCookie) return;
    target.options.headers[authModeHeader] = AuthMode.cookie.name;
    final adapter = target.httpClientAdapter;
    if (adapter is BrowserHttpClientAdapter) adapter.withCredentials = true;
  }

  static Dio newDio() => Dio(
    BaseOptions(
      baseUrl: currentBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ),
  )..silenceCorsPreflightWarning();

  /// Initializes the Dio client configuration.
  ///
  /// In debug mode, this method configures the Dio HTTP client adapter to accept
  /// all SSL certificates, which is useful for development and testing purposes
  /// when using self-signed certificates. This should not be used in production
  /// as it bypasses SSL certificate validation.
  static void init() {
    // SSL Pinning/Certificate handling removed to support Web.
    // If needed for mobile/desktop, use conditional imports.

    // Configure for web platform
    if (kIsWeb) {
      // Configure appropriate timeouts for web requests
      dio.options.connectTimeout = kDebugMode
          ? const Duration(seconds: 60) // Longer timeout for development
          : const Duration(seconds: 30); // Standard timeout for production
      dio.options.receiveTimeout = kDebugMode
          ? const Duration(seconds: 60)
          : const Duration(seconds: 30);

      // Essential headers for web requests - add proper headers
      dio.options.headers.addAll({
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      });

      // Configure proper response validation for web
      dio.options.validateStatus = (status) {
        if (status == null) return false;
        // Accept all 2xx and 3xx status codes
        if (status >= 200 && status < 400) return true;
        // Accept 401 for proper authentication handling
        if (status == 401) return true;
        return false;
      };

      // Add debug logging only in development
      if (kDebugMode) {
        if (_kFullNetworkLog) {
          dio.interceptors.add(
            LogInterceptor(
              requestBody: true,
              responseBody:
                  false, // Disabled to prevent printing binary PDF data
              error: true,
              requestHeader: true,
              responseHeader: false,
              logPrint: (obj) => print('[WEB API] $obj'),
            ),
          );

          dio.interceptors.add(
            InterceptorsWrapper(
              onRequest: (options, handler) {
                print('[WEB API] Making request to: ${options.uri}');
                print('[WEB API] Headers: ${options.headers}');
                handler.next(options);
              },
              onResponse: (response, handler) {
                print(
                  '[WEB API] Response from: ${response.requestOptions.uri}',
                );
                print('[WEB API] Status: ${response.statusCode}');
                handler.next(response);
              },
            ),
          );
        }

        // Development error interceptor with CORS guidance — always on in
        // debug builds regardless of [kFullNetworkLog], since error
        // visibility isn't the "noisy" part `FULL_NETWORK_LOG` opts out of.
        dio.interceptors.add(
          InterceptorsWrapper(
            onError: (error, handler) {
              print('[WEB ERROR] ${error.message}');
              print('[WEB ERROR] Type: ${error.type}');
              print('[WEB ERROR] Response: ${error.response}');

              // Provide helpful error messages for development
              if (error.type == DioExceptionType.connectionError) {
                print(
                  '[WEB ERROR] This is likely a CORS issue. For development:',
                );
                print(
                  '[WEB ERROR] 1. Run with: flutter run -d chrome --web-browser-flag "--disable-web-security"',
                );
                print('[WEB ERROR] 2. Or use the run_web_dev.bat script');
                print('[WEB ERROR] 3. Install CORS browser extension');
                print(
                  '[WEB ERROR] For production: Configure CORS headers on your backend server',
                );
              } else if (error.type == DioExceptionType.badResponse) {
                print(
                  '[WEB ERROR] Server returned error: ${error.response?.statusCode}',
                );
                print('[WEB ERROR] Response data: ${error.response?.data}');
              }
              handler.next(error);
            },
          ),
        );
      } else {
        // Production error handling - more user-friendly
        dio.interceptors.add(
          InterceptorsWrapper(
            onError: (error, handler) {
              // Log errors for monitoring in production
              print('[PROD ERROR] API Error: ${error.type}');

              // Don't expose internal error details in production
              if (error.type == DioExceptionType.connectionError) {
                print('[PROD ERROR] Network connection failed');
              }
              handler.next(error);
            },
          ),
        );
      }
    }
  }
}

extension on Dio {
  /// dio_web_adapter logs a debug warning (with a stack trace) for every
  /// request that triggers a CORS preflight. Our backend answers preflights
  /// correctly, so it is pure noise; real CORS failures still surface as
  /// `DioException.connectionError`.
  void silenceCorsPreflightWarning() {
    final adapter = httpClientAdapter;
    if (adapter is BrowserHttpClientAdapter) {
      adapter.enableCORSWarning = false;
    }
  }
}
