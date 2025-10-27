import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class MonasteryPinWidget extends StatelessWidget {
  final Map<String, dynamic> monastery;
  final VoidCallback onTap;
  final bool isSelected;

  const MonasteryPinWidget({
    super.key,
    required this.monastery,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isSelected ? 48.w : 40.w,
        height: isSelected ? 48.w : 40.w,
        decoration: BoxDecoration(
          color: _getPinColor(monastery),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: CustomIconWidget(
            iconName: 'temple_buddhist',
            color: Colors.white,
            size: isSelected ? 24 : 20,
          ),
        ),
      ),
    );
  }

  Color _getPinColor(Map<String, dynamic> monastery) {
    final hasTour = monastery['hasTour'] as bool? ?? false;
    final hasAudio = monastery['hasAudioGuide'] as bool? ?? false;
    final isOpen = monastery['isOpenToday'] as bool? ?? false;
    final hasOfflineContent = monastery['hasOfflineContent'] as bool? ?? false;

    if (hasTour && hasAudio && hasOfflineContent) {
      return AppTheme.lightTheme.colorScheme.tertiary; // Gold for premium
    } else if (hasTour || hasAudio) {
      return AppTheme
          .lightTheme.colorScheme.primary; // Primary for available tours
    } else if (isOpen) {
      return AppTheme.lightTheme.colorScheme.secondary; // Secondary for open
    } else {
      return Colors.grey[600]!; // Grey for basic info only
    }
  }
}
