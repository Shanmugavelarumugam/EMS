class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String forgotPassword = '/forgot-password';
  static const String profile = '/profile';
  static const String attendance = '/attendance';
  static const String changePassword = '/change-password';
  static const String otpReset = '/otp-reset';

  // Drawer menu routes
  static const String leave = '/leave';
  static const String applyLeave = '/apply-leave';
  static const String payroll = '/payroll';
  static const String notifications = '/notifications';
  static const String documents = '/documents';
  static const String holidayCalendar = '/holiday-calendar';
  static const String helpSupport = '/help-support';
  static const String settings = '/settings';

  /// Public routes that don't require authentication
  static const List<String> publicRoutes = [login, forgotPassword, otpReset];

  /// Check if a route is public (doesn't require authentication)
  static bool isPublicRoute(String route) {
    return publicRoutes.contains(route);
  }

  /// Check if a route requires authentication
  static bool isProtectedRoute(String route) {
    return !isPublicRoute(route);
  }
}
