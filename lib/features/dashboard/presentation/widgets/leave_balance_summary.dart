import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class LeaveBalanceSummary extends StatelessWidget {
  final int casualLeave;
  final int sickLeave;
  final int earnedLeave;

  const LeaveBalanceSummary({
    super.key,
    required this.casualLeave,
    required this.sickLeave,
    required this.earnedLeave,
  });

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Leave Balance',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to leave details (future implementation)
                },
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildLeaveItem(
                context,
                casualLeave,
                'Casual\nLeave',
                const LinearGradient(
                  colors: [Color(0xFFDEEBFF), Color(0xFFB3D4FF)],
                ),
                const Color(0xFF0052CC),
              ),
              _buildLeaveItem(
                context,
                sickLeave,
                'Sick\nLeave',
                const LinearGradient(
                  colors: [Color(0xFFFFEBEE), Color(0xFFFFCDD2)],
                ),
                const Color(0xFFDE350B),
              ),
              _buildLeaveItem(
                context,
                earnedLeave,
                'Earned\nLeave',
                const LinearGradient(
                  colors: [Color(0xFFE3FCEF), Color(0xFFABF5D1)],
                ),
                const Color(0xFF006644),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveItem(
    BuildContext context,
    int count,
    String label,
    LinearGradient gradient,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          height: 72,
          width: 72,
          decoration: BoxDecoration(
            gradient: gradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            height: 1.3,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
