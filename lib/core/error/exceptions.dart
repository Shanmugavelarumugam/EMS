/// Base exception class for the application
class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => 'AppException(message: $message, code: $code)';
}

/// Server exceptions (API errors)
class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

/// Network exceptions (connectivity issues)
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

/// Cache exceptions (local storage errors)
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Validation exceptions (invalid input)
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

/// Authentication exceptions
class AuthException extends AppException {
  const AuthException(super.message, {super.code});
}

/// Permission exceptions
class PermissionException extends AppException {
  const PermissionException(super.message, {super.code});
}

/// Location service exceptions
class LocationException extends AppException {
  const LocationException(super.message, {super.code});
}

/// Camera service exceptions
class CameraException extends AppException {
  const CameraException(super.message, {super.code});
}

/// Invalid state transition exception (for state machines)
class InvalidStateTransitionException extends AppException {
  const InvalidStateTransitionException(super.message, {super.code});
}
