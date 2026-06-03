/// Base class for all failures in the application
/// Used with `Either<Failure, Success>` pattern for error handling
abstract class Failure {
  final String message;
  final String? code;
  final dynamic error;

  const Failure(this.message, {this.code, this.error});

  @override
  String toString() => 'Failure(message: $message, code: $code)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure && other.message == message && other.code == code;
  }

  @override
  int get hashCode => message.hashCode ^ code.hashCode;
}

/// Server-related failures (5xx errors, API errors)
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code, super.error});
}

/// Network-related failures (no internet, timeout)
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code, super.error});
}

/// Cache-related failures (local storage errors)
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code, super.error});
}

/// Validation failures (invalid input, business logic violations)
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code, super.error});
}

/// Authentication failures (unauthorized, token expired)
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code, super.error});
}

/// Permission failures (location, camera denied)
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code, super.error});
}

/// Location service failures (GPS disabled, out of geofence)
class LocationFailure extends Failure {
  const LocationFailure(super.message, {super.code, super.error});
}

/// Camera service failures
class CameraFailure extends Failure {
  const CameraFailure(super.message, {super.code, super.error});
}
