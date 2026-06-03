import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';

/// Attendance confirmation dialogs
/// Prevents accidental actions and provides clear feedback
class AttendanceConfirmationDialogs {
  /// Show check-in confirmation dialog
  static Future<bool> showCheckInConfirmation(
    BuildContext context, {
    required String location,
    required String method,
    required DateTime time,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Iconsax.login,
                color: AppColors.success,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Confirm Check-In',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Please confirm your check-in details:',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            _buildInfoRow(
              icon: Iconsax.clock,
              label: 'Time',
              value: _formatTime(time),
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              icon: Iconsax.location,
              label: 'Location',
              value: location,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              icon: Iconsax.scan_barcode,
              label: 'Method',
              value: method,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.success,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Confirm Check-In'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  /// Show break reason selector (mandatory)
  static Future<String?> showBreakReasonSelector(BuildContext context) async {
    String? selectedReason;
    final customController = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Iconsax.pause_circle,
                  color: AppColors.warning,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Break Reason',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Please select a reason for your break:',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              _buildBreakReasonOption(
                context: context,
                icon: Iconsax.coffee,
                label: 'Tea',
                value: 'Tea',
                selectedReason: selectedReason,
                onSelected: (value) {
                  setState(() {
                    selectedReason = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildBreakReasonOption(
                context: context,
                icon: Iconsax.coffee,
                label: 'Coffee',
                value: 'Coffee',
                selectedReason: selectedReason,
                onSelected: (value) {
                  setState(() {
                    selectedReason = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildBreakReasonOption(
                context: context,
                icon: Iconsax.cake,
                label: 'Lunch',
                value: 'Lunch',
                selectedReason: selectedReason,
                onSelected: (value) {
                  setState(() {
                    selectedReason = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildBreakReasonOption(
                context: context,
                icon: Iconsax.user,
                label: 'Personal',
                value: 'Personal',
                selectedReason: selectedReason,
                onSelected: (value) {
                  setState(() {
                    selectedReason = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildBreakReasonOption(
                context: context,
                icon: Iconsax.edit,
                label: 'Other',
                value: 'Other',
                selectedReason: selectedReason,
                onSelected: (value) {
                  setState(() {
                    selectedReason = value;
                  });
                },
              ),
              if (selectedReason == 'Other') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: customController,
                  decoration: InputDecoration(
                    hintText: 'Enter custom reason',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  maxLength: 50,
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: selectedReason == null
                  ? null
                  : () {
                      final reason = selectedReason == 'Other'
                          ? customController.text.trim()
                          : selectedReason;
                      if (reason != null && reason.isNotEmpty) {
                        Navigator.of(context).pop(reason);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Start Break'),
            ),
          ],
        ),
      ),
    );

    customController.dispose();
    return result;
  }

  /// Show check-out summary dialog
  static Future<bool> showCheckOutSummary(
    BuildContext context, {
    required DateTime checkInTime,
    required DateTime checkOutTime,
    required Duration totalWorkTime,
    required int breakCount,
    required Duration totalBreakTime,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Iconsax.logout,
                color: AppColors.error,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Confirm Check-Out',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your work summary for today:',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            _buildSummaryCard(
              icon: Iconsax.clock,
              label: 'Total Work Time',
              value: _formatDuration(totalWorkTime),
              color: AppColors.primary,
            ),
            const SizedBox(height: 12),
            _buildSummaryCard(
              icon: Iconsax.login,
              label: 'Check-In',
              value: _formatTime(checkInTime),
              color: AppColors.success,
            ),
            const SizedBox(height: 12),
            _buildSummaryCard(
              icon: Iconsax.logout,
              label: 'Check-Out',
              value: _formatTime(checkOutTime),
              color: AppColors.error,
            ),
            const SizedBox(height: 12),
            _buildSummaryCard(
              icon: Iconsax.pause_circle,
              label: 'Breaks',
              value: '$breakCount breaks (${_formatDuration(totalBreakTime)})',
              color: AppColors.warning,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Confirm Check-Out'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  /// Build info row for check-in dialog
  static Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build break reason option
  static Widget _buildBreakReasonOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required String? selectedReason,
    required Function(String) onSelected,
  }) {
    final isSelected = selectedReason == value;

    return InkWell(
      onTap: () => onSelected(value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.warning.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.warning
                : Colors.grey.withValues(alpha: 0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.warning : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? AppColors.warning : Colors.black87,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Iconsax.tick_circle5,
                color: AppColors.warning,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  /// Build summary card for check-out dialog
  static Widget _buildSummaryCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Format time to HH:MM AM/PM
  static String _formatTime(DateTime time) {
    final hour = time.hour > 12 ? time.hour - 12 : time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  /// Format duration to HH:MM:SS
  static String _formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}
