import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/constants/app_colors.dart';

class QuickActionGrid extends StatelessWidget {
  final VoidCallback onApplyLeave;
  final VoidCallback onViewAttendance;
  final VoidCallback onRequests;
  final VoidCallback onPayslips;

  const QuickActionGrid({
    super.key,
    required this.onApplyLeave,
    required this.onViewAttendance,
    required this.onRequests,
    required this.onPayslips,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildActionItem(
              'Apply\nLeave',
              Iconsax.calendar_add,
              const LinearGradient(
                colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
              ),
              onApplyLeave,
            ),
            _buildActionItem(
              'View\nAttendance',
              Iconsax.clock,
              const LinearGradient(
                colors: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
              ),
              onViewAttendance,
            ),
            _buildActionItem(
              'My\nRequests',
              Iconsax.document_text,
              const LinearGradient(
                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              onRequests,
            ),
            _buildActionItem(
              'View\nPayslips',
              Iconsax.receipt_item,
              const LinearGradient(
                colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
              ),
              onPayslips,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionItem(
    String label,
    IconData icon,
    LinearGradient gradient,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: gradient.colors.first.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(child: Icon(icon, color: Colors.white, size: 28)),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
