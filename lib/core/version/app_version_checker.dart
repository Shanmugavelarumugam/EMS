import 'package:package_info_plus/package_info_plus.dart';
import 'package:injectable/injectable.dart';
import '../logging/app_logger.dart';

/// Version information model
class VersionInfo {
  final String currentVersion;
  final String minRequiredVersion;
  final String latestVersion;
  final bool forceUpdate;
  final String? updateUrl;
  final String? releaseNotes;

  const VersionInfo({
    required this.currentVersion,
    required this.minRequiredVersion,
    required this.latestVersion,
    required this.forceUpdate,
    this.updateUrl,
    this.releaseNotes,
  });

  factory VersionInfo.fromJson(
    Map<String, dynamic> json,
    String currentVersion,
  ) {
    return VersionInfo(
      currentVersion: currentVersion,
      minRequiredVersion: json['minVersion'] as String,
      latestVersion: json['latestVersion'] as String,
      forceUpdate: json['forceUpdate'] as bool? ?? false,
      updateUrl: json['updateUrl'] as String?,
      releaseNotes: json['releaseNotes'] as String?,
    );
  }
}

/// App version checker service
/// Checks if app update is required and provides version information
@lazySingleton
class AppVersionChecker {
  PackageInfo? _packageInfo;

  /// Initialize package info
  Future<void> initialize() async {
    try {
      _packageInfo = await PackageInfo.fromPlatform();
      AppLogger.info(
        'App version: ${_packageInfo?.version} (${_packageInfo?.buildNumber})',
      );
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to get package info',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get current app version
  String get currentVersion => _packageInfo?.version ?? '1.0.0';

  /// Get current build number
  String get buildNumber => _packageInfo?.buildNumber ?? '1';

  /// Get app name
  String get appName => _packageInfo?.appName ?? 'Employee App';

  /// Compare two version strings
  /// Returns: -1 if v1 < v2, 0 if equal, 1 if v1 > v2
  int compareVersions(String v1, String v2) {
    final v1Parts = v1.split('.').map(int.parse).toList();
    final v2Parts = v2.split('.').map(int.parse).toList();

    final maxLength = v1Parts.length > v2Parts.length
        ? v1Parts.length
        : v2Parts.length;

    for (int i = 0; i < maxLength; i++) {
      final v1Part = i < v1Parts.length ? v1Parts[i] : 0;
      final v2Part = i < v2Parts.length ? v2Parts[i] : 0;

      if (v1Part < v2Part) return -1;
      if (v1Part > v2Part) return 1;
    }

    return 0;
  }

  /// Check if update is required based on version info
  bool isUpdateRequired(VersionInfo versionInfo) {
    final comparison = compareVersions(
      versionInfo.currentVersion,
      versionInfo.minRequiredVersion,
    );

    final required = comparison < 0;

    if (required) {
      AppLogger.warning(
        'Update required: Current ${versionInfo.currentVersion} < Min ${versionInfo.minRequiredVersion}',
      );
    }

    return required;
  }

  /// Check if newer version is available
  bool isNewerVersionAvailable(VersionInfo versionInfo) {
    final comparison = compareVersions(
      versionInfo.currentVersion,
      versionInfo.latestVersion,
    );

    return comparison < 0;
  }

  /// Mock API call to check version
  /// In production, this would call your backend API
  Future<VersionInfo> checkVersion() async {
    try {
      await initialize();

      // Mock API response
      // In production: final response = await http.get('$baseUrl/api/app/version');
      final mockResponse = {
        'minVersion': '1.0.0',
        'latestVersion': '1.0.0',
        'forceUpdate': false,
        'updateUrl':
            'https://play.google.com/store/apps/details?id=com.example.employee_app',
        'releaseNotes': 'Bug fixes and performance improvements',
      };

      final versionInfo = VersionInfo.fromJson(mockResponse, currentVersion);

      AppLogger.info('Version check completed: ${versionInfo.latestVersion}');

      return versionInfo;
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to check version',
        error: e,
        stackTrace: stackTrace,
      );

      // Return safe defaults on error
      return VersionInfo(
        currentVersion: currentVersion,
        minRequiredVersion: '1.0.0',
        latestVersion: currentVersion,
        forceUpdate: false,
      );
    }
  }

  /// Get formatted version string
  String getVersionString() {
    return 'v$currentVersion ($buildNumber)';
  }
}
