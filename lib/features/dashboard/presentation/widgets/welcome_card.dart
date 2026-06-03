import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class WelcomeCard extends StatelessWidget {
  final String userName;
  final String employeeId;
  final String designation;
  final String department;

  const WelcomeCard({
    super.key,
    required this.userName,
    required this.employeeId,
    required this.designation,
    required this.department,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      // Removed decoration (white background/shadow) to match screenshot transparency
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header Row Removed (Now in AppBar)
            // const SizedBox(height: 24), // Removed spacer

            // Profile Section
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Greeting
                      Row(
                        children: [
                          const Text('👋', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 8),
                          Text(
                            'Good Morning,',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Name
                      Text(
                        userName,
                        style: const TextStyle(
                          fontSize: 26, // Larger font
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Badges
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildPill(
                            designation,
                            const Color(0xFFE0F2FE),
                            const Color(0xFF0284C7),
                          ), // Blueish
                          _buildPill(
                            department,
                            const Color(0xFFF1F5F9),
                            const Color(0xFF475569),
                          ), // Greyish
                        ],
                      ),
                    ],
                  ),
                ),
                // Avatar (Right Side)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFE0F2FE), // Light blue border
                      width: 1,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 32, // Large size
                    backgroundColor: const Color(0xFFE0F2FE),
                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0284C7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // ID Pill (Centered or Full width logic per screenshot looks like centered pill block)
            // Screenshot shows a light grey pill for ID centered below text?
            // Actually looks like it might be aligned. Let's make it a centered inline element.
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC), // Very light grey
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.badge_outlined,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'ID: $employeeId',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPill(String text, Color bg, Color textCol) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textCol,
        ),
      ),
    );
  }
}
