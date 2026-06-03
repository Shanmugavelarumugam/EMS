import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF5B4FFF); // Purple (matching app bar)
  static const Color secondary = Color(0xFF64748B); // Slate
  static const Color accent = Color(0xFFF59E0B); // Amber

  static const Color background = Color(0xFFF1F5F9); // Lighter Grey-Blue
  static const Color surface = Colors.white;

  static const Color textPrimary = Color(0xFF0F172A); // Darker Slate
  static const Color textSecondary = Color(0xFF64748B);

  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  static const Color border = Color(0xFFCBD5E1);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF5B4FFF), Color(0xFF4338CA)], // Purple gradient
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED), Color(0xFFDB2777)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
