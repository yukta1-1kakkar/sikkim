import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TourHotspot extends StatefulWidget {
  final double x;
  final double y;
  final String title;
  final String description;
  final String iconType;
  final VoidCallback? onTap;
  final bool isVisible;

  const TourHotspot({
    super.key,
    required this.x,
    required this.y,
    required this.title,
    required this.description,
    required this.iconType,
    this.onTap,
    required this.isVisible,
  });

  @override
  State<TourHotspot> createState() => _TourHotspotState();
}

class _TourHotspotState extends State<TourHotspot>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  bool _showInfo = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (widget.isVisible) {
      _animationController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(TourHotspot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isVisible != oldWidget.isVisible) {
      if (widget.isVisible) {
        _animationController.repeat(reverse: true);
      } else {
        _animationController.stop();
        setState(() => _showInfo = false);
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _getIconName() {
    switch (widget.iconType) {
      case 'temple':
        return 'temple_buddhist';
      case 'statue':
        return 'account_balance';
      case 'painting':
        return 'palette';
      case 'manuscript':
        return 'menu_book';
      case 'architecture':
        return 'architecture';
      case 'history':
        return 'history_edu';
      default:
        return 'info';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isVisible) return const SizedBox.shrink();

    return Positioned(
      left: widget.x * 100.w / 100 - 3.w,
      top: widget.y * 100.h / 100 - 3.w,
      child: GestureDetector(
        onTap: () {
          setState(() => _showInfo = !_showInfo);
          widget.onTap?.call();
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Pulsing hotspot indicator
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    width: 6.w,
                    height: 6.w,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primary
                          .withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(3.w),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.4),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: CustomIconWidget(
                      iconName: _getIconName(),
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),

            // Information overlay
            if (_showInfo)
              Positioned(
                left: 8.w,
                top: -2.h,
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: 60.w,
                    minWidth: 40.w,
                  ),
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.surface
                        .withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.lightTheme.shadowColor
                            .withValues(alpha: 0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.title,
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.lightTheme.colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        widget.description,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
