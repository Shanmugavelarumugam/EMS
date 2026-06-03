/// API endpoint constants
/// Organized by feature for easy maintenance
class ApiEndpoints {
  // Base paths
  static const String auth = '/auth';
  static const String attendance = '/attendance';
  static const String leave = '/leave';
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String documents = '/documents';
  static const String notifications = '/notifications';
  static const String payroll = '/payroll';

  // Auth endpoints
  static const String login = '$auth/login';
  static const String logout = '$auth/logout';
  static const String refreshToken = '$auth/refresh';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';
  static const String changePassword = '$auth/change-password';

  // Attendance endpoints
  static const String checkIn = '$attendance/check-in';
  static const String checkOut = '$attendance/check-out';
  static const String startBreak = '$attendance/start-break';
  static const String endBreak = '$attendance/end-break';
  static const String attendanceHistory = '$attendance/history';
  static const String attendanceToday = '$attendance/today';

  // Leave endpoints
  static const String leaveRequests = '$leave/requests';
  static const String leaveBalance = '$leave/balance';
  static const String applyLeave = '$leave/apply';
  static const String cancelLeave = '$leave/cancel';

  // Dashboard endpoints
  static const String dashboardSummary = '$dashboard/summary';
  static const String announcements = '$dashboard/announcements';
  static const String quickStats = '$dashboard/quick-stats';

  // Profile endpoints
  static const String userProfile = '$profile/me';
  static const String updateProfile = '$profile/update';
  static const String uploadPhoto = '$profile/upload-photo';

  // Documents endpoints
  static const String documentsList = '$documents/list';
  static const String downloadDocument = '$documents/download';

  // Notifications endpoints
  static const String notificationsList = '$notifications/list';
  static const String markAsRead = '$notifications/mark-read';
  static const String notificationSettings = '$notifications/settings';

  // Payroll endpoints
  static const String payslips = '$payroll/payslips';
  static const String downloadPayslip = '$payroll/download';

  // Version check
  static const String versionCheck = '/version/check';
}
