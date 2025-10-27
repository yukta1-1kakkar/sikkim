import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class MonasteryBottomSheetWidget extends StatelessWidget {
  final Map<String, dynamic>? selectedMonastery;
  final VoidCallback? onViewDetails;
  final VoidCallback? onClose;

  const MonasteryBottomSheetWidget({
    super.key,
    this.selectedMonastery,
    this.onViewDetails,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (selectedMonastery == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40.w,
            height: 4,
            margin: EdgeInsets.symmetric(vertical: 2.h),
            decoration: BoxDecoration(
              color: colorScheme.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Monastery image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CustomImageWidget(
                        imageUrl: selectedMonastery!['image'] as String,
                        width: 20.w,
                        height: 20.w,
                        fit: BoxFit.cover,
                        semanticLabel:
                            selectedMonastery!['semanticLabel'] as String,
                      ),
                    ),

                    SizedBox(width: 3.w),

                    // Monastery info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedMonastery!['name'] as String,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          SizedBox(height: 1.h),

                          Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'location_on',
                                color: colorScheme.onSurfaceVariant,
                                size: 16,
                              ),
                              SizedBox(width: 1.w),
                              Text(
                                '${selectedMonastery!['distance']} km away',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 1.h),

                          // Features row
                          Row(
                            children: [
                              if (selectedMonastery!['hasTour'] as bool? ??
                                  false)
                                _buildFeatureChip(
                                  context,
                                  '360° Tour',
                                  colorScheme.primary,
                                ),
                              if (selectedMonastery!['hasAudioGuide']
                                      as bool? ??
                                  false) ...[
                                SizedBox(width: 2.w),
                                _buildFeatureChip(
                                  context,
                                  'Audio Guide',
                                  colorScheme.secondary,
                                ),
                              ],
                              if (selectedMonastery!['hasOfflineContent']
                                      as bool? ??
                                  false) ...[
                                SizedBox(width: 2.w),
                                _buildFeatureChip(
                                  context,
                                  'Offline',
                                  colorScheme.tertiary,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Close button
                    IconButton(
                      onPressed: onClose,
                      icon: CustomIconWidget(
                        iconName: 'close',
                        color: colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 3.h),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/booking-flow-screen');
                        },
                        child: const Text('Book Visit'),
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onViewDetails ??
                            () {
                              Navigator.pushNamed(
                                  context, '/monastery-detail-screen');
                            },
                        child: const Text('View Details'),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 2.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureChip(BuildContext context, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
