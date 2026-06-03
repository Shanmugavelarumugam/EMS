import '../../domain/entities/dashboard_summary_entity.dart';

class DashboardSummaryModel extends DashboardSummaryEntity {
  const DashboardSummaryModel({
    required super.leaveBalance,
    required super.attendanceStatus,
    required super.totalWorkingDays,
    required super.pendingRequests,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryModel(
      leaveBalance: json['leaveBalance'] ?? 0,
      attendanceStatus: json['attendanceStatus'] ?? 'Absent',
      totalWorkingDays: json['totalWorkingDays'] ?? 0,
      pendingRequests: json['pendingRequests'] ?? 0,
    );
  }
}
