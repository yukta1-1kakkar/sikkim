import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom AppBar widget implementing Contemporary Sacred Minimalism design
/// for cultural heritage mobile applications
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final PreferredSizeWidget? bottom;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.showBackButton = true,
    this.onBackPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: foregroundColor ?? colorScheme.onSurface,
        ),
      ),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? colorScheme.surface,
      foregroundColor: foregroundColor ?? colorScheme.onSurface,
      elevation: elevation,
      surfaceTintColor: Colors.transparent,
      shadowColor: theme.shadowColor.withAlpha(51),
      leading: leading ??
          (showBackButton && Navigator.canPop(context)
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 20),
                  onPressed: onBackPressed ?? () => Navigator.pop(context),
                  tooltip: 'Back',
                )
              : null),
      actions: actions ?? _buildDefaultActions(context),
      bottom: bottom,
    );
  }

  List<Widget> _buildDefaultActions(BuildContext context) {
    return [
      // Search action for monastery discovery
      IconButton(
        icon: const Icon(Icons.search, size: 24),
        onPressed: () {
          // Navigate to search functionality
          Navigator.pushNamed(context, '/home-discovery-screen');
        },
        tooltip: 'Search monasteries',
      ),
      // Profile action
      IconButton(
        icon: const Icon(Icons.person_outline, size: 24),
        onPressed: () {
          Navigator.pushNamed(context, '/user-profile-screen');
        },
        tooltip: 'Profile',
      ),
      const SizedBox(width: 8),
    ];
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0.0),
      );
}

/// Variant of CustomAppBar for 360° tour player with minimal UI
class CustomTourAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String monasteryName;
  final VoidCallback? onClose;
  final VoidCallback? onShare;
  final bool isFullscreen;

  const CustomTourAppBar({
    super.key,
    required this.monasteryName,
    this.onClose,
    this.onShare,
    this.isFullscreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (isFullscreen) {
      return const SizedBox.shrink();
    }

    return AppBar(
      title: Text(
        monasteryName,
        style: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: colorScheme.onSurface,
        ),
      ),
      centerTitle: true,
      backgroundColor: colorScheme.surface.withAlpha(242),
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(Icons.close, size: 24),
        onPressed: onClose ?? () => Navigator.pop(context),
        tooltip: 'Close tour',
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined, size: 22),
          onPressed: onShare ??
              () {
                // Share functionality
              },
          tooltip: 'Share tour',
        ),
        IconButton(
          icon: const Icon(Icons.fullscreen, size: 24),
          onPressed: () {
            // Toggle fullscreen
          },
          tooltip: 'Fullscreen',
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Variant for booking flow with progress indicator
class CustomBookingAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final int currentStep;
  final int totalSteps;
  final VoidCallback? onCancel;

  const CustomBookingAppBar({
    super.key,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final progress = currentStep / totalSteps;

    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      centerTitle: true,
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(Icons.close, size: 24),
        onPressed: onCancel ?? () => Navigator.pop(context),
        tooltip: 'Cancel booking',
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16, top: 20),
          child: Text(
            '$currentStep/$totalSteps',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4),
        child: LinearProgressIndicator(
          value: progress,
          backgroundColor: colorScheme.outline.withAlpha(51),
          valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          minHeight: 2,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 4);
}
