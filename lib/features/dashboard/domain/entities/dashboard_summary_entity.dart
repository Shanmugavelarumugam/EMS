import 'package:equatable/equatable.dart';

class DashboardSummaryEntity extends Equatable {
  final String attendanceStatus;
  final int leaveBalance;
  final int totalWorkingDays;
  final int pendingRequests;

  const DashboardSummaryEntity({
    required this.attendanceStatus,
    required this.leaveBalance,
    required this.totalWorkingDays,
    required this.pendingRequests,
  });

  @override
  List<Object?> get props => [
    attendanceStatus,
    leaveBalance,
    totalWorkingDays,
    pendingRequests,
  ];
}
