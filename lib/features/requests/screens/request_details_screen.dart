import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';

class RequestDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> requestData;

  const RequestDetailsScreen({super.key, required this.requestData});

  @override
  Widget build(BuildContext context) {
    // Determine styles based on status
    final status = requestData['status'] ?? 'Pending';
    Color statusColor = AppColors.warning;
    Color statusBgColor = AppColors.warning.withValues(alpha: 0.1);
    IconData statusIcon = Iconsax.clock;

    if (status == 'Approved') {
      statusColor = AppColors.success;
      statusBgColor = AppColors.success.withValues(alpha: 0.1);
      statusIcon = Iconsax.tick_circle;
    } else if (status == 'Rejected') {
      statusColor = AppColors.error;
      statusBgColor = AppColors.error.withValues(alpha: 0.1);
      statusIcon = Iconsax.close_circle;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Request Details',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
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
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: statusBgColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(statusIcon, color: statusColor, size: 32),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    status,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Request ID: #REQ-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Details Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    'Request Type',
                    requestData['type'] ?? 'General',
                  ),
                  const Divider(height: 32),
                  _buildDetailRow('Date', requestData['dateRange'] ?? '-'),
                  const Divider(height: 32),
                  _buildDetailRow(
                    'Submitted On',
                    requestData['submittedDate'] ?? '-',
                  ),
                  const Divider(height: 32),
                  _buildDetailRow(
                    'Reason',
                    requestData['reason'] ?? '-',
                    isLongText: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Timeline (Mock)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Timeline',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildTimelineItem(
              title: 'Request Submitted',
              date: requestData['submittedDate'] ?? '',
              isCompleted: true,
              isFirst: true,
            ),
            _buildTimelineItem(
              title: 'Manager Review',
              date: status == 'Pending' ? 'In Progress' : 'Completed',
              isCompleted: status != 'Pending',
            ),
            _buildTimelineItem(
              title: 'Final Status',
              date: status == 'Pending' ? 'Pending' : 'Completed',
              isCompleted: status != 'Pending',
              isLast: true,
              color: statusColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isLongText = false,
  }) {
    return Row(
      crossAxisAlignment: isLongText
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            textAlign: isLongText ? TextAlign.left : TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    required String title,
    required String date,
    bool isCompleted = false,
    bool isFirst = false,
    bool isLast = false,
    Color? color,
  }) {
    final displayColor =
        color ?? (isCompleted ? AppColors.success : AppColors.textSecondary);

    return IntrinsicHeight(
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                if (!isFirst)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isCompleted ? AppColors.success : AppColors.border,
                    ),
                  ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: isCompleted ? displayColor : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isCompleted ? displayColor : AppColors.border,
                      width: 2,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isCompleted
                          ? AppColors
                                .success // Assuming next step is waiting
                          : AppColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isCompleted
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
