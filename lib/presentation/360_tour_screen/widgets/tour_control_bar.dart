import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TourControlBar extends StatelessWidget {
  final bool isPlaying;
  final bool showTranscript;
  final bool showHotspots;
  final VoidCallback? onPlayPause;
  final VoidCallback? onTranscriptToggle;
  final VoidCallback? onHotspotsToggle;
  final VoidCallback? onExit;
  final double audioProgress;
  final String currentGuideName;
  final String selectedLanguage;
  final VoidCallback? onLanguageSelect;

  const TourControlBar({
    super.key,
    required this.isPlaying,
    required this.showTranscript,
    required this.showHotspots,
    this.onPlayPause,
    this.onTranscriptToggle,
    this.onHotspotsToggle,
    this.onExit,
    required this.audioProgress,
    required this.currentGuideName,
    required this.selectedLanguage,
    this.onLanguageSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
            AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Audio progress bar
          Container(
            width: double.infinity,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: audioProgress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          SizedBox(height: 1.h),

          // Guide info and language selector
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentGuideName,
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Audio Guide • $selectedLanguage',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onLanguageSelect,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'language',
                        size: 16,
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        selectedLanguage,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),

          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildControlButton(
                icon: isPlaying ? 'pause' : 'play_arrow',
                onTap: onPlayPause,
                isActive: isPlaying,
                tooltip: isPlaying ? 'Pause audio' : 'Play audio',
              ),
              _buildControlButton(
                icon: 'subtitles',
                onTap: onTranscriptToggle,
                isActive: showTranscript,
                tooltip: 'Toggle transcript',
              ),
              _buildControlButton(
                icon: 'visibility',
                onTap: onHotspotsToggle,
                isActive: showHotspots,
                tooltip: 'Toggle hotspots',
              ),
              _buildControlButton(
                icon: 'close',
                onTap: onExit,
                isActive: false,
                tooltip: 'Exit tour',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required String icon,
    required VoidCallback? onTap,
    required bool isActive,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            color: isActive
                ? AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.2)
                : AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6.w),
            border: isActive
                ? Border.all(
                    color: AppTheme.lightTheme.colorScheme.primary
                        .withValues(alpha: 0.3),
                    width: 1,
                  )
                : null,
          ),
          child: CustomIconWidget(
            iconName: icon,
            size: 24,
            color: isActive
                ? AppTheme.lightTheme.colorScheme.primary
                : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
