import 'package:flutter/material.dart';
import '../../version/app_version_checker.dart';
import '../../constants/app_colors.dart';

/// Dialog shown when app update is required
class UpdateRequiredDialog extends StatelessWidget {
  final VersionInfo versionInfo;

  const UpdateRequiredDialog({super.key, required this.versionInfo});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !versionInfo.forceUpdate,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.system_update,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                versionInfo.forceUpdate
                    ? 'Update Required'
                    : 'Update Available',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              versionInfo.forceUpdate
                  ? 'A new version of the app is required to continue. Please update to the latest version.'
                  : 'A new version of the app is available with improvements and bug fixes.',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            _buildVersionRow('Current Version', versionInfo.currentVersion),
            const SizedBox(height: 8),
            _buildVersionRow(
              'Latest Version',
              versionInfo.latestVersion,
              isLatest: true,
            ),
            if (versionInfo.releaseNotes != null) ...[
              const SizedBox(height: 16),
              Text(
                'What\'s New:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  versionInfo.releaseNotes!,
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (!versionInfo.forceUpdate)
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Later', style: TextStyle(color: Colors.grey[600])),
            ),
          ElevatedButton(
            onPressed: () {
              // In production, open app store/play store
              // if (versionInfo.updateUrl != null) {
              //   launchUrl(Uri.parse(versionInfo.updateUrl!));
              // }
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Update Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionRow(
    String label,
    String version, {
    bool isLatest = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: isLatest
                ? AppColors.success.withValues(alpha: 0.1)
                : Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            version,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isLatest ? AppColors.success : Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }
}
