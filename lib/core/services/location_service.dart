import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:injectable/injectable.dart';
import '../../features/attendance/models/check_in_result.dart';

@lazySingleton
class LocationService {
  // Office coordinates (example - should be configurable)
  static const double officeLatitude = 12.9716;
  static const double officeLongitude = 77.5946;
  static const double geofenceRadiusMeters = 500.0; // 500 meters

  /// Check if running on a supported platform
  bool get _isSupportedPlatform =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Get current location
  Future<Position?> getCurrentLocation() async {
    if (!_isSupportedPlatform) {
      // Return mock location for macOS (office location for testing)
      return Position(
        latitude: officeLatitude,
        longitude: officeLongitude,
        timestamp: DateTime.now(),
        accuracy: 10.0,
        altitude: 0.0,
        altitudeAccuracy: 0.0,
        heading: 0.0,
        headingAccuracy: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
      );
    }

    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null;
      }

      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      // Get position
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      return null;
    }
  }

  /// Calculate distance from office
  double calculateDistanceFromOffice(double latitude, double longitude) {
    return Geolocator.distanceBetween(
      officeLatitude,
      officeLongitude,
      latitude,
      longitude,
    );
  }

  /// Check if location is within geofence
  bool isWithinGeofence(double latitude, double longitude) {
    final distance = calculateDistanceFromOffice(latitude, longitude);
    return distance <= geofenceRadiusMeters;
  }

  /// Get address from coordinates
  Future<String?> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    if (!_isSupportedPlatform) {
      // Return mock address for macOS
      return 'Office Location (Development Mode)';
    }

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.locality}, ${place.country}';
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Verify location for check-in
  Future<LocationData?> verifyLocation() async {
    final position = await getCurrentLocation();

    if (position == null) {
      return null;
    }

    final distance = calculateDistanceFromOffice(
      position.latitude,
      position.longitude,
    );

    final isWithin = isWithinGeofence(position.latitude, position.longitude);

    final address = await getAddressFromCoordinates(
      position.latitude,
      position.longitude,
    );

    return LocationData(
      latitude: position.latitude,
      longitude: position.longitude,
      accuracy: position.accuracy,
      address: address,
      distanceFromOffice: distance,
      isWithinGeofence: isWithin,
    );
  }
}
