import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class MonasteryListViewWidget extends StatelessWidget {
  final List<Map<String, dynamic>> monasteries;
  final ValueChanged<Map<String, dynamic>>? onMonasteryTap;

  const MonasteryListViewWidget({
    super.key,
    required this.monasteries,
    this.onMonasteryTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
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

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Monasteries (${monasteries.length})',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: colorScheme.onSurfaceVariant,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              itemCount: monasteries.length,
              separatorBuilder: (context, index) => SizedBox(height: 2.h),
              itemBuilder: (context, index) {
                final monastery = monasteries[index];
                return _buildMonasteryCard(context, monastery);
              },
            ),
          ),

          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildMonasteryCard(
      BuildContext context, Map<String, dynamic> monastery) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          onMonasteryTap?.call(monastery);
          Navigator.pushNamed(context, '/monastery-detail-screen');
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Row(
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomImageWidget(
                  imageUrl: monastery['image'] as String,
                  width: 25.w,
                  height: 25.w,
                  fit: BoxFit.cover,
                  semanticLabel: monastery['semanticLabel'] as String,
                ),
              ),

              SizedBox(width: 3.w),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      monastery['name'] as String,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 1.h),

                    Text(
                      monastery['location'] as String,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 1.h),

                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'location_on',
                          color: colorScheme.onSurfaceVariant,
                          size: 14,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          '${monastery['distance']} km away',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 2.h),

                    // Features
                    Wrap(
                      spacing: 2.w,
                      runSpacing: 1.h,
                      children: [
                        if (monastery['hasTour'] as bool? ?? false)
                          _buildFeatureChip(
                              context, '360° Tour', colorScheme.primary),
                        if (monastery['hasAudioGuide'] as bool? ?? false)
                          _buildFeatureChip(
                              context, 'Audio', colorScheme.secondary),
                        if (monastery['isOpenToday'] as bool? ?? false)
                          _buildFeatureChip(context, 'Open', Colors.green),
                        if (monastery['hasOfflineContent'] as bool? ?? false)
                          _buildFeatureChip(
                              context, 'Offline', colorScheme.tertiary),
                      ],
                    ),
                  ],
                ),
              ),

              // Action button
              Column(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/360-tour-player-screen');
                    },
                    icon: CustomIconWidget(
                      iconName: 'play_circle_filled',
                      color: colorScheme.primary,
                      size: 32,
                    ),
                  ),
                  Text(
                    'Start Tour',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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
