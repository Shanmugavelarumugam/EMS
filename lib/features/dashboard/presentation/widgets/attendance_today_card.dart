import 'dart:async';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/models/attendance_method.dart';
import '../../../../core/di/injection.dart';
import '../../../attendance/services/attendance_verification_service.dart';
import '../../../attendance/widgets/check_in_method_selector.dart';
import '../../../attendance/widgets/attendance_confirmation_dialogs.dart';

class AttendanceTodayCard extends StatefulWidget {
  final String date;
  final String shift;

  const AttendanceTodayCard({
    super.key,
    required this.date,
    required this.shift,
  });

  @override
  State<AttendanceTodayCard> createState() => _AttendanceTodayCardState();
}

class _AttendanceTodayCardState extends State<AttendanceTodayCard> {
  // Attendance states
  bool _isCheckedIn = false;
  bool _isCheckedOut = false;
  bool _isPaused = false;

  // Time tracking
  DateTime? _checkInTime;
  DateTime? _checkOutTime;
  int _elapsedSeconds = 0;
  Timer? _timer;

  // Break tracking
  String? _currentBreakReason;

  // Method selection
  bool _isVerifying = false;
  late final AttendanceVerificationService _verificationService;

  @override
  void initState() {
    super.initState();
    _verificationService = getIt<AttendanceVerificationService>();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _handleCheckIn() async {
    // Show method selector
    await showDialog(
      context: context,
      builder: (context) => CheckInMethodSelector(
        onMethodSelected: (method) => _processCheckIn(method),
      ),
    );
  }

  Future<void> _processCheckIn(AttendanceMethod method) async {
    setState(() {
      _isVerifying = true;
    });

    // Verify check-in based on method
    final result = await _verificationService.verifyCheckIn(method);

    setState(() {
      _isVerifying = false;
    });

    if (result.success) {
      // Show confirmation dialog
      if (mounted) {
        final confirmed =
            await AttendanceConfirmationDialogs.showCheckInConfirmation(
              context,
              location: result.location?.address ?? 'Unknown',
              method: method.toString().split('.').last,
              time: result.timestamp ?? DateTime.now(),
            );

        if (!confirmed) {
          return;
        }
      }

      // Proceed with check-in
      setState(() {
        _isCheckedIn = true;
        _checkInTime = result.timestamp;
        _elapsedSeconds = 0;
        _isPaused = false;
      });
      _startTimer();

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.message ?? 'Check-in successful'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } else {
      // Show error message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.errorMessage ?? 'Check-in failed'),
            backgroundColor: const Color(0xFFDC2626),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  void _handlePauseResume() async {
    if (_isPaused) {
      // Resume from break
      setState(() {
        _isPaused = false;
        _currentBreakReason = null;
      });
      _startTimer();
    } else {
      // Start break - show reason selector
      final reason =
          await AttendanceConfirmationDialogs.showBreakReasonSelector(context);

      if (reason != null && reason.isNotEmpty) {
        setState(() {
          _isPaused = true;
          _currentBreakReason = reason;
        });
        _timer?.cancel();
      }
    }
  }

  void _handleCheckOut() async {
    if (_checkInTime == null) return;

    final checkOutTime = DateTime.now();
    final totalWorkTime = Duration(seconds: _elapsedSeconds);

    // Show check-out summary
    final confirmed = await AttendanceConfirmationDialogs.showCheckOutSummary(
      context,
      checkInTime: _checkInTime!,
      checkOutTime: checkOutTime,
      totalWorkTime: totalWorkTime,
      breakCount: 0, // TODO: Track break count
      totalBreakTime: Duration.zero, // TODO: Track total break time
    );

    if (confirmed) {
      setState(() {
        _isCheckedOut = true;
        _checkOutTime = checkOutTime;
      });
      _timer?.cancel();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Checked out successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused) {
        setState(() {
          _elapsedSeconds++;
        });
      }
    });
  }

  String _formatTime(DateTime? time) {
    if (time == null) return '--:--';
    final hour = time.hour > 12 ? time.hour - 12 : time.hour;
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')} $period';
  }

  String _formatDuration(int seconds) {
    final hours = (seconds ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((seconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Title + Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Today's Attendance",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _isCheckedOut
                        ? [const Color(0xFFDC2626), const Color(0xFFB91C1C)]
                        : _isCheckedIn
                        ? [const Color(0xFF10B981), const Color(0xFF059669)]
                        : [const Color(0xFFF59E0B), const Color(0xFFD97706)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _isCheckedOut
                      ? 'CHECKED OUT'
                      : _isCheckedIn
                      ? 'PRESENT'
                      : 'NOT CHECKED IN',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Date Row
          Row(
            children: [
              const Icon(
                Iconsax.calendar_1,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                widget.date,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              const Icon(
                Iconsax.clock,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  widget.shift,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Break Mode UI - Compact and Clean
          if (_isPaused && _currentBreakReason != null) ...[
            // Working Time Display with Break Badge
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  // Break Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.warning,
                          AppColors.warning.withValues(alpha: 0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Iconsax.pause_circle5,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'On $_currentBreakReason Break',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Working Time Label
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.clock, color: AppColors.primary, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'WORKING TIME',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Timer
                  Text(
                    _formatDuration(_elapsedSeconds),
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Pause indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.pause, size: 14, color: Colors.grey[700]),
                        const SizedBox(width: 6),
                        Text(
                          'Timer Paused',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ] else if (_isCheckedIn && !_isCheckedOut) ...[
            // Normal Working Time Display
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.clock, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'WORKING TIME',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _formatDuration(_elapsedSeconds),
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      letterSpacing: 2,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ],

          // In/Out Time Blocks
          Row(
            children: [
              Expanded(
                child: _buildTimeBlock(
                  label: "In-Time",
                  time: _formatTime(_checkInTime),
                  icon: Iconsax.login,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF0F9FF), Color(0xFFE0F2FE)],
                  ),
                  iconColor: const Color(0xFF0284C7),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTimeBlock(
                  label: "Out-Time",
                  time: _formatTime(_checkOutTime),
                  icon: Iconsax.logout,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFEF3F2), Color(0xFFFEE2E2)],
                  ),
                  iconColor: const Color(0xFFDC2626),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Action Buttons
          if (!_isCheckedOut)
            Row(
              children: [
                if (!_isCheckedIn)
                  Expanded(
                    child: _isVerifying
                        ? Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  'Verifying...',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : _buildActionButton(
                            label: 'Check In',
                            icon: Iconsax.login,
                            gradient: AppColors.primaryGradient,
                            onPressed: _handleCheckIn,
                          ),
                  ),
                if (_isCheckedIn) ...[
                  Expanded(
                    child: _buildActionButton(
                      label: _isPaused ? 'Resume' : 'Pause',
                      icon: _isPaused ? Iconsax.play5 : Iconsax.pause5,
                      gradient: LinearGradient(
                        colors: _isPaused
                            ? [const Color(0xFF10B981), const Color(0xFF059669)]
                            : [
                                const Color(0xFFF59E0B),
                                const Color(0xFFD97706),
                              ],
                      ),
                      onPressed: _handlePauseResume,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Opacity(
                      opacity: _isPaused ? 0.5 : 1.0,
                      child: _buildActionButton(
                        label: 'Check Out',
                        icon: Iconsax.logout5,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF43F5E), Color(0xFFDC2626)],
                        ),
                        onPressed: _isPaused ? () {} : _handleCheckOut,
                      ),
                    ),
                  ),
                ],
              ],
            ),

          // Checked Out Message
          if (_isCheckedOut)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.success.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Iconsax.tick_circle,
                    color: AppColors.success,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Attendance Marked',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Total: ${_formatDuration(_elapsedSeconds)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.success.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTimeBlock({
    required String label,
    required String time,
    required IconData icon,
    required LinearGradient gradient,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: iconColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            time,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required LinearGradient gradient,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
