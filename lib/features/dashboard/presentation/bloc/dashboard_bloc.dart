import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/dashboard_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository dashboardRepository;

  DashboardBloc({required this.dashboardRepository})
    : super(DashboardInitial()) {
    on<LoadDashboardData>(_onLoadDashboardData);
    on<RefreshDashboardData>(_onRefreshDashboardData);
  }

  Future<void> _onLoadDashboardData(
    LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    try {
      final summary = await dashboardRepository.getDashboardSummary();
      emit(DashboardLoaded(summary: summary));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }

  Future<void> _onRefreshDashboardData(
    RefreshDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    // Keep showing current data while refreshing, or show loading?
    // Usually for pull-to-refresh we don't clear the screen.
    // But for simplicity let's just re-load.
    try {
      final summary = await dashboardRepository.getDashboardSummary();
      emit(DashboardLoaded(summary: summary));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }
}
