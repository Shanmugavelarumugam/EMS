import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../core/di/injection.dart';
import '../core/navigation/auth_guard.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/auth/presentation/screens/change_password_screen.dart';
import '../features/home/screens/main_screen.dart';
import '../features/auth/presentation/screens/otp_reset_screen.dart';
import '../features/leave/screens/leave_screen.dart';
import '../features/leave/screens/apply_leave_screen.dart';
import '../features/payroll/screens/payroll_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/documents/screens/documents_screen.dart';
import '../features/holiday_calendar/screens/holiday_calendar_screen.dart';
import '../features/help_support/screens/help_support_screen.dart';
import '../features/settings/screens/settings_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final routeName = settings.name ?? '/';
    final AuthGuard authGuard = getIt<AuthGuard>();

    // Check if route requires authentication
    if (AppRoutes.isProtectedRoute(routeName)) {
      // Return a future builder that checks auth status
      return MaterialPageRoute(
        builder: (_) => FutureBuilder<bool>(
          future: authGuard.isAuthenticated(),
          builder: (context, snapshot) {
            // Show loading while checking auth
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            // If not authenticated, redirect to login with return URL
            if (snapshot.data != true) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.of(context).pushReplacementNamed(
                  AppRoutes.login,
                  arguments: routeName, // Pass return URL
                );
              });
              return const SizedBox.shrink();
            }

            // User is authenticated, show the requested screen
            return _buildScreen(routeName, settings);
          },
        ),
      );
    }

    // Public routes - no auth required
    return MaterialPageRoute(builder: (_) => _buildScreen(routeName, settings));
  }

  /// Build the actual screen widget based on route name
  static Widget _buildScreen(String routeName, RouteSettings settings) {
    switch (routeName) {
      case AppRoutes.splash:
        return const LoginScreen(); // Temporary Splash
      case AppRoutes.login:
        return const LoginScreen();
      case AppRoutes.dashboard:
        return const MainScreen();
      case AppRoutes.forgotPassword:
        return const ForgotPasswordScreen();
      case AppRoutes.changePassword:
        return const ChangePasswordScreen();
      case AppRoutes.otpReset:
        // Argument extraction would happen here in a real app
        return const OtpResetScreen(email: 'test@example.com');

      // Drawer menu routes
      case AppRoutes.leave:
        return const LeaveScreen();
      case AppRoutes.applyLeave:
        return const ApplyLeaveScreen();
      case AppRoutes.payroll:
        return const PayrollScreen();
      case AppRoutes.notifications:
        return const NotificationsScreen();
      case AppRoutes.documents:
        return const DocumentsScreen();
      case AppRoutes.holidayCalendar:
        return const HolidayCalendarScreen();
      case AppRoutes.helpSupport:
        return const HelpSupportScreen();
      case AppRoutes.settings:
        return const SettingsScreen();

      default:
        return Scaffold(
          body: Center(child: Text('No route defined for $routeName')),
        );
    }
  }
}
