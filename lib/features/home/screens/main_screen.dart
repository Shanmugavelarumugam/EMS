import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../../dashboard/presentation/screens/dashboard_screen.dart';
import '../../attendance/screens/attendance_screen.dart';
import '../../requests/screens/create_request_screen.dart';
import '../../attendance/widgets/attendance_calendar_dialog.dart';
import '../../../shared/ai/screens/ai_screen.dart';
import '../../requests/screens/requests_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../../shared/widgets/app_drawer.dart';
import '../../../shared/bottom_nav/custom_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    const DashboardScreen(),
    const AttendanceScreen(),
    const AiScreen(),
    const RequestsScreen(),
    const ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      // Hide AppBar for Dashboard (Index 0) only, as it has its own header.
      // Other tabs (Attendance, etc.) use the MainScreen AppBar.
      appBar: _currentIndex == 0 ? null : _buildAppBar(_currentIndex),
      extendBody: true,
      drawer: const AppDrawer(),
      body: Stack(
        children: [
          // Content Layer
          IndexedStack(index: _currentIndex, children: _screens),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
      floatingActionButton: _currentIndex == 3 ? _buildRequestFab() : null,
    );
  }

  Widget _buildRequestFab() {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateRequestScreen()),
        );
      },
      backgroundColor: AppColors.primary,
      icon: const Icon(Iconsax.add, color: Colors.white),
      label: const Text(
        'New Request',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(int index) {
    final config = _getAppBarConfig(index);

    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight + 20),
      child: Container(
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left: Spacing reserved (Menu is only on dashboard inside its header)
                const SizedBox(width: 40),

                // Center: Title
                Expanded(
                  child: Center(
                    child: Text(
                      config.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),

                // Right: Action Icons
                if (config.actions.isNotEmpty)
                  config.actions.first
                else
                  const SizedBox(width: 40),
              ],
            ),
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

  AppBarConfig _getAppBarConfig(int index) {
    switch (index) {
      case 0:
        return AppBarConfig(
          title: 'Dashboard',
          subtitle: '',
          actions: [],
        ); // Unused
      case 1:
        return AppBarConfig(
          title: 'Attendance',
          subtitle: 'Track your attendance',
          actions: [
            _buildHeaderAction(Iconsax.calendar_1, () {
              showDialog(
                context: context,
                builder: (context) => const AttendanceCalendarDialog(),
              );
            }),
          ],
        );
      case 2:
        return AppBarConfig(
          title: 'AI Assistant',
          subtitle: 'Your smart companion',
          actions: [],
        );
      case 3:
        return AppBarConfig(
          title: 'Requests',
          subtitle: 'Manage your requests',
          actions: [_buildHeaderAction(Iconsax.filter, () {})],
        );
      case 4:
        return AppBarConfig(
          title: 'Profile',
          subtitle: 'Manage your profile',
          actions: [_buildHeaderAction(Iconsax.setting, () {})],
        );
      default:
        return AppBarConfig(title: 'App', subtitle: 'Welcome', actions: []);
    }
  }
}

class AppBarConfig {
  final String title;
  final String subtitle;
  final List<Widget> actions;

  AppBarConfig({
    required this.title,
    required this.subtitle,
    required this.actions,
  });
}
