import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PermissionService {
  // Check if platform supports permissions (not web or desktop)
  bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Request location permission
  Future<bool> requestLocationPermission() async {
    if (!_isSupportedPlatform) {
      // On macOS/unsupported platforms, assume granted for development
      return true;
    }

    final status = await Permission.location.request();
    return status.isGranted;
  }

  /// Request camera permission
  Future<bool> requestCameraPermission() async {
    if (!_isSupportedPlatform) {
      // On macOS/unsupported platforms, assume granted for development
      return true;
    }

    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Request both location and camera permissions
  Future<Map<String, bool>> requestBothPermissions() async {
    if (!_isSupportedPlatform) {
      // On macOS/unsupported platforms, assume granted for development
      return {'location': true, 'camera': true};
    }

    final Map<Permission, PermissionStatus> statuses = await [
      Permission.location,
      Permission.camera,
    ].request();

    return {
      'location': statuses[Permission.location]?.isGranted ?? false,
      'camera': statuses[Permission.camera]?.isGranted ?? false,
    };
  }

  /// Check if location permission is granted
  Future<bool> hasLocationPermission() async {
    if (!_isSupportedPlatform) {
      // On macOS/unsupported platforms, assume granted for development
      return true;
    }

    final status = await Permission.location.status;
    return status.isGranted;
  }

  /// Check if camera permission is granted
  Future<bool> hasCameraPermission() async {
    if (!_isSupportedPlatform) {
      // On macOS/unsupported platforms, assume granted for development
      return true;
    }

    final status = await Permission.camera.status;
    return status.isGranted;
  }

  /// Open app settings
  Future<void> openAppSettings() async {
    if (_isSupportedPlatform) {
      await openAppSettings();
    }
  }
}
