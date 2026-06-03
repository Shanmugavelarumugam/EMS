/// Application environment types
enum AppEnvironment { development, staging, production }

/// Environment configuration for the application
/// Manages API URLs, feature flags, and environment-specific settings
class EnvConfig {
  static AppEnvironment _currentEnv = AppEnvironment.development;

  /// Set the current environment
  static void setEnvironment(AppEnvironment env) {
    _currentEnv = env;
  }

  /// Get current environment
  static AppEnvironment get currentEnvironment => _currentEnv;

  /// Base API URL based  // API Configuration
  static String get baseUrl {
    switch (_currentEnv) {
      case AppEnvironment.development:
        return 'http://localhost:3000/api';
      case AppEnvironment.staging:
        return 'https://staging-api.example.com/api';
      case AppEnvironment.production:
        return 'https://api.example.com/api';
    }
  }

  static String get wsUrl {
    switch (_currentEnv) {
      case AppEnvironment.development:
        return 'ws://localhost:3000';
      case AppEnvironment.staging:
        return 'wss://staging-api.example.com';
      case AppEnvironment.production:
        return 'wss://api.example.com';
    }
  }

  // API Timeout in milliseconds
  static int get apiTimeout {
    switch (_currentEnv) {
      case AppEnvironment.development:
        return 30000; // 30 seconds for development
      case AppEnvironment.staging:
        return 20000; // 20 seconds for staging
      case AppEnvironment.production:
        return 15000; // 15 seconds for production
    }
  }

  /// Feature flags
  static bool get enableLogging => _currentEnv != AppEnvironment.production;
  static bool get enableCrashReporting =>
      _currentEnv == AppEnvironment.production;
  static bool get enableDebugTools => _currentEnv == AppEnvironment.development;
  static bool get enableMockData => _currentEnv == AppEnvironment.development;

  /// API timeouts (in seconds)
  static int get connectionTimeout {
    switch (_currentEnv) {
      case AppEnvironment.production:
        return 30;
      case AppEnvironment.staging:
        return 45;
      case AppEnvironment.development:
        return 60;
    }
  }

  static int get receiveTimeout {
    switch (_currentEnv) {
      case AppEnvironment.production:
        return 30;
      case AppEnvironment.staging:
        return 45;
      case AppEnvironment.development:
        return 60;
    }
  }

  /// Environment checks
  static bool get isDevelopment => _currentEnv == AppEnvironment.development;
  static bool get isStaging => _currentEnv == AppEnvironment.staging;
  static bool get isProduction => _currentEnv == AppEnvironment.production;

  /// App version info
  static const String appVersion = '1.0.0';
  static const int buildNumber = 1;

  /// Office location (for geofencing)
  static const double officeLatitude = 12.9716;
  static const double officeLongitude = 77.5946;
  static const double geofenceRadius = 500.0; // meters
}
