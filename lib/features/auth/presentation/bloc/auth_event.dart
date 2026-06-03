abstract class AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested({required this.email, required this.password});
}

class LogoutRequested extends AuthEvent {}

class ForgotPasswordRequested extends AuthEvent {
  final String email;

  ForgotPasswordRequested({required this.email});
}

class OtpSubmitted extends AuthEvent {
  final String email;
  final String otp;

  OtpSubmitted({required this.email, required this.otp});
}

class ResetPasswordSubmitted extends AuthEvent {
  final String email;
  final String newPassword;

  ResetPasswordSubmitted({required this.email, required this.newPassword});
}

class ChangePasswordSubmitted extends AuthEvent {
  final String currentPassword;
  final String newPassword;

  ChangePasswordSubmitted({
    required this.currentPassword,
    required this.newPassword,
  });
}
