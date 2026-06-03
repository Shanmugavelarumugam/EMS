import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class OtpResetScreen extends StatefulWidget {
  final String email;

  const OtpResetScreen({super.key, required this.email});

  @override
  State<OtpResetScreen> createState() => _OtpResetScreenState();
}

class _OtpResetScreenState extends State<OtpResetScreen> {
  final _otpController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpController.dispose();
    _passController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  void _onVerifyAndReset() {
    if (_formKey.currentState!.validate()) {
      // In a real app, you might verify OTP first, then token, then reset.
      // For this simplified flow, we'll verify OTP first.
      context.read<AuthBloc>().add(
        OtpSubmitted(email: widget.email, otp: _otpController.text),
      );

      // NOTE: Ideally, you'd wait for success then call reset password.
      // This is a simplification.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is OtpVerified) {
            // Now trigger password reset
            context.read<AuthBloc>().add(
              ResetPasswordSubmitted(
                email: widget.email,
                newPassword: _passController.text,
              ),
            );
          } else if (state is PasswordChanged) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Password changed successfully')),
            );
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Enter OTP sent to ${widget.email}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                AppTextField(
                  hintText: 'OTP',
                  controller: _otpController,
                  validator: (v) => v!.isEmpty ? 'Enter OTP' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hintText: 'New Password',
                  controller: _passController,
                  obscureText: true,
                  validator: (v) => v!.length < 6 ? 'Min 6 chars' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hintText: 'Confirm Password',
                  controller: _confirmPassController,
                  obscureText: true,
                  validator: (v) {
                    if (v != _passController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return PrimaryButton(
                      label: 'Reset Password',
                      isLoading: state is AuthLoading,
                      onPressed: _onVerifyAndReset,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
