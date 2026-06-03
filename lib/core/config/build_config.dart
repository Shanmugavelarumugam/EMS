class BuildConfig {
  // Use dart-define to set this flag.
  // Run with: flutter run --dart-define=PRODUCTION=true
  static const bool isProduction = bool.fromEnvironment(
    'PRODUCTION',
    defaultValue: false,
  );

  static const bool enableLogs = !isProduction;
  static const bool enableDebugTools = !isProduction;

  // Add more environment-specific configs here
}
