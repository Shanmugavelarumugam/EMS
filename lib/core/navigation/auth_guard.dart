import 'package:injectable/injectable.dart';
import '../security/secure_storage_service.dart';

/// Authentication guard for route protection
/// Checks if user is authenticated before allowing access to protected routes
@lazySingleton
class AuthGuard {
  final SecureStorageService _secureStorage;

  AuthGuard(this._secureStorage);

  /// Check if user is currently authenticated
  /// Returns true if auth token exists and is valid
  Future<bool> isAuthenticated() async {
    return await _secureStorage.isAuthenticated();
  }

  /// Get current user ID if authenticated
  Future<String?> getCurrentUserId() async {
    if (await isAuthenticated()) {
      return await _secureStorage.getUserId();
    }
    return null;
  }

  /// Get current user email if authenticated
  Future<String?> getCurrentUserEmail() async {
    if (await isAuthenticated()) {
      return await _secureStorage.getUserEmail();
    }
    return null;
  }
}
