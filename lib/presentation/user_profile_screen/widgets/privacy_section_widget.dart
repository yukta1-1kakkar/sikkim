import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class PrivacySectionWidget extends StatefulWidget {
  final Map<String, bool> privacySettings;
  final Function(String, bool) onPrivacySettingChanged;

  const PrivacySectionWidget({
    super.key,
    required this.privacySettings,
    required this.onPrivacySettingChanged,
  });

  @override
  State<PrivacySectionWidget> createState() => _PrivacySectionWidgetState();
}

class _PrivacySectionWidgetState extends State<PrivacySectionWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'privacy_tip',
                  color: colorScheme.primary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Privacy & Data',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            Text(
              'Manage how your data is collected and used to enhance your monastery exploration experience.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 2.h),
            _buildPrivacyOption(
              context,
              'dataCollection',
              'Data Collection',
              'Allow collection of usage data to improve app experience',
              'data_usage',
            ),
            _buildPrivacyOption(
              context,
              'analytics',
              'Analytics',
              'Help us understand how you use the app to make it better',
              'analytics',
            ),
            _buildPrivacyOption(
              context,
              'marketingCommunications',
              'Marketing Communications',
              'Receive personalized recommendations and cultural content',
              'campaign',
            ),
            _buildPrivacyOption(
              context,
              'locationTracking',
              'Location Services',
              'Use your location to suggest nearby monasteries and tours',
              'location_on',
            ),
            SizedBox(height: 2.h),
            // Privacy Policy and Terms Links
            _buildLegalLinks(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyOption(
    BuildContext context,
    String key,
    String title,
    String description,
    String iconName,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = widget.privacySettings[key] ?? false;

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Row(
        children: [
          Container(
            width: 10.w,
            height: 10.w,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: iconName,
              color: colorScheme.primary,
              size: 5.w,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          Switch(
            value: isEnabled,
            onChanged: (value) {
              widget.onPrivacySettingChanged(key, value);
              _showPrivacyFeedback(context, title, value);
            },
            activeColor: colorScheme.primary,
            inactiveThumbColor: colorScheme.outline,
            inactiveTrackColor: colorScheme.outline.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildLegalLinks(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        Divider(
          color: colorScheme.outline.withValues(alpha: 0.2),
          thickness: 1,
        ),
        SizedBox(height: 1.h),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => _showPrivacyPolicy(context),
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.primary,
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                ),
                child: Text(
                  'Privacy Policy',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
            Container(
              width: 1,
              height: 4.h,
              color: colorScheme.outline.withValues(alpha: 0.3),
            ),
            Expanded(
              child: TextButton(
                onPressed: () => _showTermsOfService(context),
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.primary,
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                ),
                child: Text(
                  'Terms of Service',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showPrivacyFeedback(
      BuildContext context, String settingName, bool enabled) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$settingName ${enabled ? 'enabled' : 'disabled'}',
        ),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Privacy Policy'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monastery360 Privacy Policy',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: 1.h),
                const Text(
                  'We are committed to protecting your privacy and ensuring the security of your personal information while you explore the rich cultural heritage of Sikkim monasteries.\n\n'
                  'Data Collection:\n'
                  '• Location data for monastery recommendations\n'
                  '• Usage analytics to improve app experience\n'
                  '• Booking information for visit management\n\n'
                  'Data Usage:\n'
                  '• Personalized monastery recommendations\n'
                  '• Offline tour content delivery\n'
                  '• Cultural event notifications\n\n'
                  'Your data is never shared with third parties without your explicit consent.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showTermsOfService(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Terms of Service'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monastery360 Terms of Service',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: 1.h),
                const Text(
                  'By using Monastery360, you agree to these terms:\n\n'
                  'Respectful Use:\n'
                  '• Respect monastery rules and cultural practices\n'
                  '• Follow photography and audio recording guidelines\n'
                  '• Maintain appropriate behavior during visits\n\n'
                  'Content Usage:\n'
                  '• 360° tours and content are for personal use only\n'
                  '• Commercial redistribution is prohibited\n'
                  '• Respect intellectual property rights\n\n'
                  'Cultural Sensitivity:\n'
                  '• Honor Buddhist traditions and customs\n'
                  '• Support monastery preservation efforts\n'
                  '• Contribute to sustainable cultural tourism',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
