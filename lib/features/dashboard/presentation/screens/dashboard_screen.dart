import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/attendance_today_card.dart';
import '../widgets/leave_balance_summary.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/announcements_list.dart';
import '../widgets/recent_requests_status.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Timer state
  bool _isCheckedIn = false;
  bool _isPaused = false;
  DateTime? _checkInTime;
  Duration _elapsedTime = Duration.zero;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _handleCheckInOut() {
    setState(() {
      if (!_isCheckedIn) {
        // Check In
        _isCheckedIn = true;
        _isPaused = false;
        _checkInTime = DateTime.now();
        _elapsedTime = Duration.zero;
        _startTimer();
      } else if (!_isPaused) {
        // Pause
        _isPaused = true;
        _timer?.cancel();
      } else {
        // Check Out
        _isCheckedIn = false;
        _isPaused = false;
        _timer?.cancel();
        _elapsedTime = Duration.zero;
        _checkInTime = null;
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_checkInTime != null) {
        setState(() {
          _elapsedTime = DateTime.now().difference(_checkInTime!);
        });
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DashboardBloc(dashboardRepository: DashboardRepositoryImpl())
            ..add(LoadDashboardData()),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100), // Space for bottom nav
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // 2. Attendance
                      const AttendanceTodayCard(
                        date: "Wed, 02 Feb 2026",
                        shift: "General Shift (9AM - 6PM)",
                      ),

                      const SizedBox(height: 16),

                      // 3. Leave Balance
                      const LeaveBalanceSummary(
                        casualLeave: 12,
                        sickLeave: 5,
                        earnedLeave: 18,
                      ),

                      const SizedBox(height: 24),

                      // 4. Quick Actions
                      QuickActionGrid(
                        onApplyLeave: () {},
                        onViewAttendance: () {},
                        onRequests: () {},
                        onPayslips: () {},
                      ),

                      const SizedBox(height: 24),

                      // 5. Announcements
                      const AnnouncementsList(
                        announcements: [
                          {
                            'date': '24 Oct',
                            'title': 'Diwali Holiday Announced',
                            'description':
                                'Office will remain closed on 31st Oct & 1st Nov.',
                          },
                          {
                            'date': '20 Oct',
                            'title': 'New HR Policy Update',
                            'description':
                                'Please review the updated leave policy in the portal.',
                          },
                          {
                            'date': '15 Oct',
                            'title': 'Q4 Town Hall',
                            'description':
                                'Join us for the quarterly town hall meeting.',
                          },
                        ],
                      ),

                      const SizedBox(height: 16),

                      // 6. Recent Request
                      const RecentRequestsStatus(
                        requestType: "Work From Home",
                        dateRange: "25 Oct - 26 Oct",
                        status: "Pending",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF5B4FFF), // Vibrant purple matching the image
            Color(0xFF4338CA),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Top Bar (Menu, Title, Actions)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left: Menu Icon
                  GestureDetector(
                    onTap: () => Scaffold.of(context).openDrawer(),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Iconsax.menu_1,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),

                  // Center: Title
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Dashboard',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),

                  // Right: Action Icons
                  _buildHeaderAction(Iconsax.notification, () {}),
                ],
              ),

              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Good Morning,",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Alex Johnson",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Check In/Out Button
                  GestureDetector(
                    onTap: _handleCheckInOut,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: _isCheckedIn && !_isPaused ? 8 : 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: _isCheckedIn && !_isPaused
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Check In",
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Iconsax.pause,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _formatDuration(_elapsedTime),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _isPaused ? Iconsax.logout : Iconsax.clock,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _isPaused ? "Check Out" : "Check In",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderAction(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}
