import '../../features/auth/domain/entities/user_entity.dart';

abstract class AuthService {
  Future<UserEntity> login(String email, String password);
  Future<void> logout();
  Future<bool> isAuthenticated();
}
