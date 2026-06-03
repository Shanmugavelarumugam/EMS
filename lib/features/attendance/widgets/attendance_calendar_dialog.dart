import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../screens/attendance_details_screen.dart';

class AttendanceCalendarDialog extends StatefulWidget {
  const AttendanceCalendarDialog({super.key});

  @override
  State<AttendanceCalendarDialog> createState() =>
      _AttendanceCalendarDialogState();
}

class _AttendanceCalendarDialogState extends State<AttendanceCalendarDialog> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  final Map<DateTime, String> _attendanceData = {
    DateTime(2026, 2, 1): 'present',
    DateTime(2026, 2, 2): 'present',
    DateTime(2026, 2, 3): 'absent',
    DateTime(2026, 2, 4): 'present',
    DateTime(2026, 2, 5): 'present',
    DateTime(2026, 2, 6): 'leave',
    DateTime(2026, 2, 7): 'holiday',
    DateTime(2026, 2, 8): 'holiday',
  };

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Monthly Attendance',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Iconsax.close_circle,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const Divider(),

            // Calendar
            TableCalendar(
              firstDay: DateTime.utc(2025, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
                _showDayDetails(selectedDay);
              },
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() => _calendarFormat = format);
                }
              },
              onPageChanged: (focusedDay) => _focusedDay = focusedDay,
              calendarStyle: const CalendarStyle(
                outsideDaysVisible: false,
                defaultTextStyle: TextStyle(fontWeight: FontWeight.w500),
                weekendTextStyle: TextStyle(color: AppColors.textSecondary),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  return _buildCalendarDay(day);
                },
                selectedBuilder: (context, day, focusedDay) {
                  return _buildCalendarDay(day, isSelected: true);
                },
                todayBuilder: (context, day, focusedDay) {
                  return _buildCalendarDay(day, isToday: true);
                },
              ),
            ),

            const SizedBox(height: 16),

            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem('Present', AppColors.success),
                _buildLegendItem('Absent', AppColors.error),
                _buildLegendItem('Holiday', Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDayDetails(DateTime date) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AttendanceDetailsScreen(date: date),
      ),
    );
  }

  Widget _buildCalendarDay(
    DateTime day, {
    bool isSelected = false,
    bool isToday = false,
  }) {
    final status = _getAttendanceStatus(day);
    Color bgColor = Colors.transparent;
    Color textColor = AppColors.textPrimary;
    BoxBorder? border;

    if (isSelected) {
      border = Border.all(color: AppColors.primary, width: 2);
    }

    if (isToday && !isSelected) {
      border = Border.all(
        color: AppColors.primary.withValues(alpha: 0.5),
        width: 1,
      );
    }

    if (status == 'present') {
      bgColor = AppColors.success.withValues(alpha: 0.15);
      textColor = AppColors.success;
    } else if (status == 'absent') {
      bgColor = AppColors.error.withValues(alpha: 0.15);
      textColor = AppColors.error;
    } else if (status == 'leave') {
      bgColor = AppColors.warning.withValues(alpha: 0.15);
      textColor = AppColors.warning;
    } else if (status == 'holiday') {
      bgColor = Colors.blue.withValues(alpha: 0.15);
      textColor = Colors.blue;
    }

    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: border,
      ),
      child: Center(
        child: Text(
          '${day.day}',
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  String? _getAttendanceStatus(DateTime day) {
    final dateKey = DateTime(day.year, day.month, day.day);
    return _attendanceData[dateKey];
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
