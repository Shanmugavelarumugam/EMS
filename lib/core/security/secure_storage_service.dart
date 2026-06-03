import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import '../logging/app_logger.dart';

/// Secure storage service for sensitive data
/// Uses platform-specific secure storage (Keychain on iOS, KeyStore on Android)
@lazySingleton
class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  // Storage keys
  static const String _keyAuthToken = 'auth_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';

  /// Save authentication token
  Future<void> saveAuthToken(String token) async {
    try {
      await _storage.write(key: _keyAuthToken, value: token);
      AppLogger.debug('Auth token saved securely');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to save auth token',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get authentication token
  Future<String?> getAuthToken() async {
    try {
      return await _storage.read(key: _keyAuthToken);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to read auth token',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Save refresh token
  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: _keyRefreshToken, value: token);
      AppLogger.debug('Refresh token saved securely');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to save refresh token',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _keyRefreshToken);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to read refresh token',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Save user ID
  Future<void> saveUserId(String userId) async {
    try {
      await _storage.write(key: _keyUserId, value: userId);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to save user ID',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get user ID
  Future<String?> getUserId() async {
    try {
      return await _storage.read(key: _keyUserId);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to read user ID',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Save user email
  Future<void> saveUserEmail(String email) async {
    try {
      await _storage.write(key: _keyUserEmail, value: email);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to save user email',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get user email
  Future<String?> getUserEmail() async {
    try {
      return await _storage.read(key: _keyUserEmail);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to read user email',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getAuthToken();
    return token != null && token.isNotEmpty;
  }

  /// Clear all stored data (logout)
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      AppLogger.info('All secure storage cleared');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to clear secure storage',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Clear authentication tokens only
  Future<void> clearAuthTokens() async {
    try {
      await _storage.delete(key: _keyAuthToken);
      await _storage.delete(key: _keyRefreshToken);
      AppLogger.info('Auth tokens cleared');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to clear auth tokens',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
