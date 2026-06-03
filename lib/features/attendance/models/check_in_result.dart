import 'package:equatable/equatable.dart';

class CheckInResult extends Equatable {
  final bool success;
  final String? message;
  final DateTime? timestamp;
  final LocationData? location;
  final String? photoPath;
  final String? errorMessage;

  const CheckInResult({
    required this.success,
    this.message,
    this.timestamp,
    this.location,
    this.photoPath,
    this.errorMessage,
  });

  factory CheckInResult.success({
    String? message,
    DateTime? timestamp,
    LocationData? location,
    String? photoPath,
  }) {
    return CheckInResult(
      success: true,
      message: message ?? 'Check-in successful',
      timestamp: timestamp ?? DateTime.now(),
      location: location,
      photoPath: photoPath,
    );
  }

  factory CheckInResult.failure(String errorMessage) {
    return CheckInResult(success: false, errorMessage: errorMessage);
  }

  @override
  List<Object?> get props => [
    success,
    message,
    timestamp,
    location,
    photoPath,
    errorMessage,
  ];
}

class LocationData extends Equatable {
  final double latitude;
  final double longitude;
  final double accuracy;
  final String? address;
  final double? distanceFromOffice;
  final bool isWithinGeofence;

  const LocationData({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    this.address,
    this.distanceFromOffice,
    required this.isWithinGeofence,
  });

  @override
  List<Object?> get props => [
    latitude,
    longitude,
    accuracy,
    address,
    distanceFromOffice,
    isWithinGeofence,
  ];
}
