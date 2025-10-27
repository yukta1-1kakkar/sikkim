import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PanoramaViewer extends StatefulWidget {
  final String imageUrl;
  final List<Map<String, dynamic>> hotspots;
  final bool showHotspots;
  final Function(String, String, String)? onHotspotTap;

  const PanoramaViewer({
    super.key,
    required this.imageUrl,
    required this.hotspots,
    required this.showHotspots,
    this.onHotspotTap,
  });

  @override
  State<PanoramaViewer> createState() => _PanoramaViewerState();
}

class _PanoramaViewerState extends State<PanoramaViewer> {
  final TransformationController _transformationController =
      TransformationController();
  double _rotationX = 0.0;
  double _rotationY = 0.0;
  double _scale = 1.0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeViewer();
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _initializeViewer() {
    // Simulate image loading
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    });
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    setState(() {
      _rotationX += details.delta.dx * 0.01;
      _rotationY += details.delta.dy * 0.01;

      // Clamp vertical rotation
      _rotationY = _rotationY.clamp(-1.5, 1.5);
    });
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    setState(() {
      _scale = (_scale * details.scale).clamp(0.5, 3.0);
    });
  }

  void _resetView() {
    setState(() {
      _rotationX = 0.0;
      _rotationY = 0.0;
      _scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black,
      child: Stack(
        children: [
          // 360° Image viewer
          GestureDetector(
            onPanUpdate: _handlePanUpdate,
            onScaleUpdate: _handleScaleUpdate,
            onDoubleTap: _resetView,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              child: _isLoading ? _buildLoadingState() : _buildPanoramaImage(),
            ),
          ),

          // Hotspots overlay
          if (widget.showHotspots && !_isLoading)
            ...widget.hotspots.map((hotspot) => _buildHotspot(hotspot)),

          // Loading overlay
          if (_isLoading) _buildLoadingOverlay(),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey[900]!,
            Colors.grey[800]!,
            Colors.grey[900]!,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 15.w,
              height: 15.w,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Loading 360° Experience...',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanoramaImage() {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(_rotationY)
        ..rotateY(_rotationX)
        ..scale(_scale),
      child: CustomImageWidget(
        imageUrl: widget.imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        semanticLabel:
            "360-degree panoramic view of monastery interior with traditional Buddhist architecture, ornate decorations, and sacred artifacts",
      ),
    );
  }

  Widget _buildHotspot(Map<String, dynamic> hotspot) {
    final x = (hotspot['x'] as double) * 100.w / 100;
    final y = (hotspot['y'] as double) * 100.h / 100;

    return Positioned(
      left: x - 3.w,
      top: y - 3.w,
      child: GestureDetector(
        onTap: () {
          widget.onHotspotTap?.call(
            hotspot['title'] as String,
            hotspot['description'] as String,
            hotspot['type'] as String,
          );
        },
        child: Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(
            color:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.9),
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
            iconName: _getHotspotIcon(hotspot['type'] as String),
            size: 20,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black.withValues(alpha: 0.7),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(6.w),
          decoration: BoxDecoration(
            color:
                AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 12.w,
                height: 12.w,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppTheme.lightTheme.colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Preparing immersive experience...',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getHotspotIcon(String type) {
    switch (type) {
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
}
