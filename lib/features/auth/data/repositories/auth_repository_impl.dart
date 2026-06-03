import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';
import '../../../../core/security/secure_storage_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SecureStorageService _secureStorage;

  AuthRepositoryImpl(this._secureStorage);

  // Simulating a delay to mimic network request
  Future<void> _mockDelay() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  Future<UserEntity> login(String email, String password) async {
    await _mockDelay();

    // Mock validation - TEMPORARY: Allow any credentials
    await Future.delayed(
      const Duration(milliseconds: 500),
    ); // Shorten delay for testing

    // if (email == 'user@example.com' && password == 'password') {
    final user = UserModel(
      id: '1',
      name: 'Test User',
      email: email.isEmpty ? 'test@example.com' : email,
      role: 'Employee',
      designation: 'Senior Developer',
      department: 'Engineering',
      token: 'mock_token_12345',
    );

    // Save token to secure storage
    await _secureStorage.saveAuthToken(user.token);

    return user;
    // } else {
    //   throw Exception('Invalid Credentials');
    // }
  }

  // Not in domain interface yet, keep as specific methods or add to interface later
  @override
  Future<void> forgotPassword(String email) async {
    await _mockDelay();
    // Logic to trigger OTP sending would go here
  }

  @override
  Future<void> verifyOtp(String email, String otp) async {
    await _mockDelay();
    if (otp != '1234') {
      throw Exception('Invalid OTP');
    }
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await _mockDelay();
    // Logic to update password
  }

  @override
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    await _mockDelay();
    // Logic to change password
  }

  @override
  Future<void> logout() async {
    await _mockDelay();
    await _secureStorage.clearAll();
  }
}
