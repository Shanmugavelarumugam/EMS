import 'package:logger/logger.dart';
import '../env/env_config.dart';

/// Centralized logging service for the application
/// Provides consistent logging across all modules
/// Respects environment configuration for log levels
class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    level: _getLogLevel(),
  );

  /// Get log level based on environment
  static Level _getLogLevel() {
    if (EnvConfig.isProduction) {
      return Level.warning; // Only warnings and errors in production
    } else if (EnvConfig.isStaging) {
      return Level.info; // Info and above in staging
    } else {
      return Level.debug; // All logs in development
    }
  }

  /// Log debug information (only in development)
  static void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvConfig.enableLogging) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log general information
  static void info(String message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvConfig.enableLogging) {
      _logger.i(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log warnings
  static void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// Log errors (always logged)
  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log fatal errors (always logged)
  static void fatal(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }

  /// Log trace information (verbose, development only)
  static void trace(String message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvConfig.enableDebugTools) {
      _logger.t(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log API request
  static void apiRequest(
    String method,
    String url, {
    Map<String, dynamic>? data,
  }) {
    if (EnvConfig.enableLogging) {
      info('API Request: $method $url', data);
    }
  }

  /// Log API response
  static void apiResponse(String url, int statusCode, {dynamic data}) {
    if (EnvConfig.enableLogging) {
      info('API Response: $url [$statusCode]', data);
    }
  }

  /// Log performance metric
  static void performance(String operation, Duration duration) {
    if (EnvConfig.enableDebugTools) {
      debug('Performance: $operation took ${duration.inMilliseconds}ms');
    }
  }
}
