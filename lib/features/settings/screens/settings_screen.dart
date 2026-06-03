import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _darkMode = false;
  bool _biometricAuth = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Settings',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Settings
            const Text(
              'Account',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            _buildSettingCard(
              'Edit Profile',
              'Update your personal information',
              Iconsax.user_edit,
              AppColors.primary,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'Change Password',
              'Update your account password',
              Iconsax.lock,
              AppColors.success,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'Privacy',
              'Manage your privacy settings',
              Iconsax.shield_tick,
              AppColors.warning,
              onTap: () {},
            ),

            const SizedBox(height: 32),

            // Notifications
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            _buildSwitchCard(
              'Enable Notifications',
              'Receive all notifications',
              Iconsax.notification,
              AppColors.primary,
              _notificationsEnabled,
              (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildSwitchCard(
              'Email Notifications',
              'Receive notifications via email',
              Iconsax.sms,
              AppColors.success,
              _emailNotifications,
              (value) {
                setState(() {
                  _emailNotifications = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildSwitchCard(
              'Push Notifications',
              'Receive push notifications',
              Iconsax.notification_bing,
              AppColors.warning,
              _pushNotifications,
              (value) {
                setState(() {
                  _pushNotifications = value;
                });
              },
            ),

            const SizedBox(height: 32),

            // App Preferences
            const Text(
              'App Preferences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            _buildSwitchCard(
              'Dark Mode',
              'Enable dark theme',
              Iconsax.moon,
              AppColors.primary,
              _darkMode,
              (value) {
                setState(() {
                  _darkMode = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildSwitchCard(
              'Biometric Authentication',
              'Use fingerprint or face ID',
              Iconsax.finger_scan,
              AppColors.error,
              _biometricAuth,
              (value) {
                setState(() {
                  _biometricAuth = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'Language',
              'English (US)',
              Iconsax.language_square,
              AppColors.success,
              onTap: () {},
            ),

            const SizedBox(height: 32),

            // About
            const Text(
              'About',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            _buildSettingCard(
              'Terms of Service',
              'Read our terms and conditions',
              Iconsax.document_text,
              AppColors.primary,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'Privacy Policy',
              'Read our privacy policy',
              Iconsax.shield_security,
              AppColors.success,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'About App',
              'Version 1.0.0',
              Iconsax.info_circle,
              AppColors.warning,
              onTap: () {},
            ),

            const SizedBox(height: 32),

            // Danger Zone
            const Text(
              'Danger Zone',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 16),

            _buildSettingCard(
              'Clear Cache',
              'Clear app cache data',
              Iconsax.trash,
              AppColors.error,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              'Delete Account',
              'Permanently delete your account',
              Iconsax.danger,
              AppColors.error,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard(
    String title,
    String subtitle,
    IconData icon,
    Color color, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Iconsax.arrow_right_3,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeTrackColor: color),
        ],
      ),
    );
  }
}
