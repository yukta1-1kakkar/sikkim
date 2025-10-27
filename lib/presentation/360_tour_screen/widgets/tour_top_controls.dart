import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TourTopControls extends StatelessWidget {
  final String monasteryName;
  final VoidCallback? onClose;
  final VoidCallback? onDownload;
  final VoidCallback? onShare;
  final VoidCallback? onFullscreen;
  final bool isFullscreen;
  final bool isDownloaded;
  final bool isDownloading;

  const TourTopControls({
    super.key,
    required this.monasteryName,
    this.onClose,
    this.onDownload,
    this.onShare,
    this.onFullscreen,
    required this.isFullscreen,
    required this.isDownloaded,
    required this.isDownloading,
  });

  @override
  Widget build(BuildContext context) {
    if (isFullscreen) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
            AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Close button
            GestureDetector(
              onTap: onClose,
              child: Container(
                width: 10.w,
                height: 10.w,
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: CustomIconWidget(
                  iconName: 'close',
                  size: 24,
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
            ),

            SizedBox(width: 3.w),

            // Monastery name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    monasteryName,
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '360° Virtual Tour',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Action buttons
            Row(
              children: [
                // Download button
                GestureDetector(
                  onTap: isDownloading ? null : onDownload,
                  child: Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: isDownloaded
                          ? AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.1)
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: isDownloading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppTheme.lightTheme.colorScheme.primary,
                              ),
                            ),
                          )
                        : CustomIconWidget(
                            iconName:
                                isDownloaded ? 'download_done' : 'download',
                            size: 20,
                            color: isDownloaded
                                ? AppTheme.lightTheme.colorScheme.primary
                                : AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                  ),
                ),

                SizedBox(width: 2.w),

                // Share button
                GestureDetector(
                  onTap: onShare,
                  child: Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: CustomIconWidget(
                      iconName: 'share',
                      size: 20,
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),

                SizedBox(width: 2.w),

                // Fullscreen button
                GestureDetector(
                  onTap: onFullscreen,
                  child: Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: CustomIconWidget(
                      iconName: 'fullscreen',
                      size: 20,
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
