import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../app.dart' as app;
import '../security/secure_storage_service.dart';
import '../logging/app_logger.dart';
import '../env/env_config.dart';
import 'api_endpoints.dart';

/// Authentication Interceptor
/// Injects auth token into all requests
@lazySingleton
class AuthInterceptor extends Interceptor {
  final SecureStorageService _secureStorage;

  AuthInterceptor(this._secureStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Get auth token from secure storage
    final token = await _secureStorage.getAuthToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      AppLogger.debug('Added auth token to request: ${options.path}');
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized - token expired
    if (err.response?.statusCode == 401) {
      AppLogger.warning('401 Unauthorized - attempting token refresh');

      try {
        // Try to refresh token
        final newToken = await _refreshToken();

        if (newToken != null) {
          // Retry the original request with new token
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $newToken';

          final dio = Dio();
          final response = await dio.fetch(options);
          return handler.resolve(response);
        } else {
          // Refresh failed - logout user
          await _handleLogout();
          return handler.reject(err);
        }
      } catch (e) {
        AppLogger.error('Token refresh failed', error: e);
        await _handleLogout();
        return handler.reject(err);
      }
    }

    handler.next(err);
  }

  /// Refresh the authentication token
  Future<String?> _refreshToken() async {
    try {
      final refreshToken = await _secureStorage.getRefreshToken();
      if (refreshToken == null) {
        AppLogger.warning('No refresh token available');
        return null;
      }

      // Call refresh token endpoint
      final dio = Dio(BaseOptions(baseUrl: EnvConfig.baseUrl));
      final response = await dio.post(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];

        // Save new tokens
        await _secureStorage.saveAuthToken(newToken);
        if (newRefreshToken != null) {
          await _secureStorage.saveRefreshToken(newRefreshToken);
        }

        AppLogger.info('Token refreshed successfully');
        return newToken;
      }

      return null;
    } catch (e) {
      AppLogger.error('Error refreshing token', error: e);
      return null;
    }
  }

  /// Handle user logout - clear tokens and navigate to login
  Future<void> _handleLogout() async {
    AppLogger.info('Auto-logout: clearing tokens and redirecting to login');
    await _secureStorage.clearAll();

    // Navigate to login screen using global navigator key
    if (app.navigatorKey.currentState != null) {
      app.navigatorKey.currentState!.pushNamedAndRemoveUntil(
        '/login', // AppRoutes.login
        (route) => false,
      );
    }
  }
}

/// Logging Interceptor
/// Logs all requests and responses in development
@lazySingleton
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.apiRequest(options.method, '${options.baseUrl}${options.path}');

      if (options.data != null) {
        AppLogger.debug('Request Data: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        AppLogger.debug('Query Parameters: ${options.queryParameters}');
      }
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.apiResponse(
        response.requestOptions.path,
        response.statusCode ?? 0,
      );

      if (response.data != null) {
        AppLogger.debug('Response Data: ${response.data}');
      }
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.error(
        'API Error: ${err.requestOptions.method} ${err.requestOptions.path}',
        error: err,
      );

      if (err.response != null) {
        AppLogger.error('Error Response: ${err.response?.data}');
      }
    }

    handler.next(err);
  }
}

/// Retry Interceptor
/// Retries failed requests due to network issues
@lazySingleton
class RetryInterceptor extends Interceptor {
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only retry on connection errors
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError) {
      final retryCount = err.requestOptions.extra['retry_count'] ?? 0;

      if (retryCount < maxRetries) {
        AppLogger.warning(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.path}',
        );

        // Wait before retrying
        await Future.delayed(retryDelay * (retryCount + 1));

        // Increment retry count
        err.requestOptions.extra['retry_count'] = retryCount + 1;

        // Retry the request
        try {
          final dio = Dio();
          final response = await dio.fetch(err.requestOptions);
          return handler.resolve(response);
        } catch (e) {
          // If retry fails, continue with error
          return handler.next(err);
        }
      } else {
        AppLogger.error('Max retries reached for: ${err.requestOptions.path}');
      }
    }

    handler.next(err);
  }
}
