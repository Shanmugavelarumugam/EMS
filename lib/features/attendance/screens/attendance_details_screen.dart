import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../requests/screens/create_request_screen.dart';

class AttendanceDetailsScreen extends StatelessWidget {
  final DateTime date;

  const AttendanceDetailsScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    // Logic for State
    final today = DateTime.now();
    final isToday =
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
    final isFuture = date.isAfter(today) && !isToday;

    // Mock Data Logic
    final isWeekend =
        date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;

    String status = 'Present';
    String checkIn = '09:30 AM';
    String checkOut = '06:30 PM';
    String totalHours = '8h 45m';
    String remarks = 'On Time';
    Color statusColor = AppColors.success;

    // Determine values based on state
    if (isFuture) {
      status = 'Upcoming';
      checkIn = '00:00';
      checkOut = '00:00';
      totalHours = '00h 00m';
      remarks = '-';
      statusColor = AppColors.textSecondary;
    } else if (isWeekend) {
      status = 'Holiday';
      checkIn = '--:--';
      checkOut = '--:--';
      totalHours = '0h 0m';
      remarks = 'Weekend';
      statusColor = Colors.blue;
    } else if (isToday) {
      // Today (Simulate Present)
      status = 'Present (Today)';
      // Keep default times
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Attendance Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      floatingActionButton: (isFuture)
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateRequestScreen(),
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              icon: const Icon(Iconsax.document_text, color: Colors.white),
              label: const Text(
                'Apply Leave',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: 100,
        ),
        child: Column(
          children: [
            // Date Header
            Text(
              DateFormat('EEEE, MMMM d, yyyy').format(date),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Time Line
            Row(
              children: [
                Expanded(
                  child: _buildTimeCard(
                    'Check In',
                    checkIn,
                    Iconsax.login,
                    (isFuture || isWeekend)
                        ? AppColors.textSecondary
                        : AppColors.success,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTimeCard(
                    'Check Out',
                    checkOut,
                    Iconsax.logout,
                    (isFuture || isWeekend)
                        ? AppColors.textSecondary
                        : AppColors.error,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Details List
            _buildDetailItem('Total Working Hours', totalHours, Iconsax.clock),
            _buildDetailItem(
              'Break Duration',
              (isFuture || isWeekend) ? '0m' : '45m',
              Iconsax.coffee,
            ),
            _buildDetailItem(
              'Attendance Type',
              (isFuture || isWeekend) ? '-' : 'Office',
              Iconsax.building,
            ),
            _buildDetailItem('Remarks', remarks, Iconsax.note_text),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeCard(String label, String time, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            time,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
