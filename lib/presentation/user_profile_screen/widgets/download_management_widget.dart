import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DownloadManagementWidget extends StatefulWidget {
  final double usedStorage;
  final double totalStorage;
  final List<Map<String, dynamic>> downloadedTours;
  final Function(String) onDeleteTour;
  final VoidCallback onClearAll;

  const DownloadManagementWidget({
    super.key,
    required this.usedStorage,
    required this.totalStorage,
    required this.downloadedTours,
    required this.onDeleteTour,
    required this.onClearAll,
  });

  @override
  State<DownloadManagementWidget> createState() =>
      _DownloadManagementWidgetState();
}

class _DownloadManagementWidgetState extends State<DownloadManagementWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final storagePercentage = widget.usedStorage / widget.totalStorage;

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
                  iconName: 'download',
                  color: colorScheme.primary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Download Management',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            // Storage Usage Meter
            _buildStorageUsage(context, storagePercentage),
            SizedBox(height: 2.h),
            // Downloaded Tours List
            if (widget.downloadedTours.isNotEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Downloaded Tours (${widget.downloadedTours.length})',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showClearAllDialog(context),
                    child: Text(
                      'Clear All',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              ...widget.downloadedTours
                  .map((tour) => _buildTourItem(context, tour)),
            ] else ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    CustomIconWidget(
                      iconName: 'cloud_download',
                      color: colorScheme.onSurfaceVariant,
                      size: 8.w,
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'No downloaded tours',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'Download tours for offline viewing',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStorageUsage(BuildContext context, double percentage) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Storage Used',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            Text(
              '${widget.usedStorage.toStringAsFixed(1)} GB / ${widget.totalStorage.toStringAsFixed(1)} GB',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        LinearProgressIndicator(
          value: percentage,
          backgroundColor: colorScheme.outline.withValues(alpha: 0.2),
          valueColor: AlwaysStoppedAnimation<Color>(
            percentage > 0.8 ? colorScheme.error : colorScheme.primary,
          ),
          minHeight: 6,
        ),
      ],
    );
  }

  Widget _buildTourItem(BuildContext context, Map<String, dynamic> tour) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: colorScheme.primary.withValues(alpha: 0.1),
            ),
            child: tour['thumbnail'] != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: CustomImageWidget(
                      imageUrl: tour['thumbnail'],
                      width: 12.w,
                      height: 12.w,
                      fit: BoxFit.cover,
                      semanticLabel:
                          "Thumbnail image of ${tour['name']} monastery showing the main building exterior",
                    ),
                  )
                : CustomIconWidget(
                    iconName: 'view_in_ar',
                    color: colorScheme.primary,
                    size: 6.w,
                  ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tour['name'] ?? 'Unknown Tour',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  '${tour['size']} MB • Downloaded ${tour['downloadDate']}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showDeleteDialog(context, tour),
            icon: CustomIconWidget(
              iconName: 'delete_outline',
              color: colorScheme.error,
              size: 5.w,
            ),
            tooltip: 'Delete tour',
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, Map<String, dynamic> tour) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Tour'),
          content: Text(
              'Are you sure you want to delete "${tour['name']}"? This will free up ${tour['size']} MB of storage.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onDeleteTour(tour['id']);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${tour['name']} deleted'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Delete',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear All Downloads'),
          content: Text(
              'Are you sure you want to delete all ${widget.downloadedTours.length} downloaded tours? This will free up ${widget.usedStorage.toStringAsFixed(1)} GB of storage.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onClearAll();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All downloads cleared'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Clear All',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
        );
      },
    );
  }
}
