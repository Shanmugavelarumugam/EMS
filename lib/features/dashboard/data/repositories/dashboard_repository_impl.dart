import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/entities/dashboard_summary_entity.dart';
import '../models/dashboard_summary_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<DashboardSummaryEntity> getDashboardSummary() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock Data
    return const DashboardSummaryModel(
      attendanceStatus: "Present",
      leaveBalance: 12,
      totalWorkingDays: 22,
      pendingRequests: 3,
    );
  }
}
