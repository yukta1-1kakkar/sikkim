import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class NotificationPreferencesWidget extends StatefulWidget {
  final Map<String, bool> notificationSettings;
  final Function(String, bool) onSettingChanged;

  const NotificationPreferencesWidget({
    super.key,
    required this.notificationSettings,
    required this.onSettingChanged,
  });

  @override
  State<NotificationPreferencesWidget> createState() =>
      _NotificationPreferencesWidgetState();
}

class _NotificationPreferencesWidgetState
    extends State<NotificationPreferencesWidget> {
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
                  iconName: 'notifications',
                  color: colorScheme.primary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Notification Preferences',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            _buildNotificationOption(
              context,
              'tourUpdates',
              'Tour Updates',
              'Get notified about new monastery tours and content',
              'tour_outlined',
            ),
            _buildNotificationOption(
              context,
              'bookingReminders',
              'Booking Reminders',
              'Receive reminders about your upcoming monastery visits',
              'calendar_today',
            ),
            _buildNotificationOption(
              context,
              'whatsappNotifications',
              'WhatsApp Notifications',
              'Get booking confirmations and updates via WhatsApp',
              'chat',
            ),
            _buildNotificationOption(
              context,
              'culturalEvents',
              'Cultural Events',
              'Stay informed about festivals and special monastery events',
              'event',
            ),
            _buildNotificationOption(
              context,
              'promotionalOffers',
              'Promotional Offers',
              'Receive notifications about discounts and special offers',
              'local_offer',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationOption(
    BuildContext context,
    String key,
    String title,
    String description,
    String iconName,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = widget.notificationSettings[key] ?? false;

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
              widget.onSettingChanged(key, value);
              _showFeedback(context, title, value);
            },
            activeColor: colorScheme.primary,
            inactiveThumbColor: colorScheme.outline,
            inactiveTrackColor: colorScheme.outline.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  void _showFeedback(BuildContext context, String settingName, bool enabled) {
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
}
