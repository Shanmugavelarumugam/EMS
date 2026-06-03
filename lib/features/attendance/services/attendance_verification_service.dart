import 'package:injectable/injectable.dart';
import '../../../core/services/location_service.dart';
import '../../../core/services/camera_service.dart';
import '../../../core/services/permission_service.dart';
import '../../../core/models/attendance_method.dart';
import '../models/check_in_result.dart';

@lazySingleton
class AttendanceVerificationService {
  final LocationService _locationService;
  final CameraService _cameraService;
  final PermissionService _permissionService;

  AttendanceVerificationService(
    this._locationService,
    this._cameraService,
    this._permissionService,
  );

  /// Verify check-in based on selected method
  Future<CheckInResult> verifyCheckIn(AttendanceMethod method) async {
    switch (method) {
      case AttendanceMethod.normal:
        return _verifyNormalCheckIn();

      case AttendanceMethod.location:
        return _verifyLocationCheckIn();

      case AttendanceMethod.locationCamera:
        return _verifyLocationCameraCheckIn();
    }
  }

  /// Normal check-in (no verification needed)
  Future<CheckInResult> _verifyNormalCheckIn() async {
    return CheckInResult.success(
      message: 'Checked in successfully',
      timestamp: DateTime.now(),
    );
  }

  /// Location-based check-in
  Future<CheckInResult> _verifyLocationCheckIn() async {
    // Check permission
    final hasPermission = await _permissionService.hasLocationPermission();
    if (!hasPermission) {
      final granted = await _permissionService.requestLocationPermission();
      if (!granted) {
        return CheckInResult.failure(
          'Location permission is required for this check-in method',
        );
      }
    }

    // Get and verify location
    final locationData = await _locationService.verifyLocation();

    if (locationData == null) {
      return CheckInResult.failure(
        'Unable to get your location. Please check your location settings.',
      );
    }

    if (!locationData.isWithinGeofence) {
      return CheckInResult.failure(
        'You are ${locationData.distanceFromOffice?.toStringAsFixed(0)}m away from office. Please check in from office premises.',
      );
    }

    return CheckInResult.success(
      message: 'Location verified successfully',
      timestamp: DateTime.now(),
      location: locationData,
    );
  }

  /// Location + Camera check-in
  Future<CheckInResult> _verifyLocationCameraCheckIn() async {
    // Check permissions
    final permissions = await _permissionService.requestBothPermissions();

    if (!permissions['location']!) {
      return CheckInResult.failure(
        'Location permission is required for this check-in method',
      );
    }

    if (!permissions['camera']!) {
      return CheckInResult.failure(
        'Camera permission is required for this check-in method',
      );
    }

    // Verify location first
    final locationData = await _locationService.verifyLocation();

    if (locationData == null) {
      return CheckInResult.failure(
        'Unable to get your location. Please check your location settings.',
      );
    }

    if (!locationData.isWithinGeofence) {
      return CheckInResult.failure(
        'You are ${locationData.distanceFromOffice?.toStringAsFixed(0)}m away from office. Please check in from office premises.',
      );
    }

    // Capture photo
    final photoPath = await _cameraService.capturePhoto();

    if (photoPath == null) {
      return CheckInResult.failure('Photo capture was cancelled or failed');
    }

    return CheckInResult.success(
      message: 'Location and photo verified successfully',
      timestamp: DateTime.now(),
      location: locationData,
      photoPath: photoPath,
    );
  }
}
