import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom BottomNavigationBar implementing Contemporary Sacred Minimalism
/// for cultural heritage mobile applications
class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;
  final bool showLabels;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    this.onTap,
    this.showLabels = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            _handleNavigation(context, index);
            onTap?.call(index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: colorScheme.primary,
          unselectedItemColor: colorScheme.onSurfaceVariant,
          selectedLabelStyle: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          showSelectedLabels: showLabels,
          showUnselectedLabels: showLabels,
          items: _buildNavigationItems(),
        ),
      ),
    );
  }

  List<BottomNavigationBarItem> _buildNavigationItems() {
    return [
      const BottomNavigationBarItem(
        icon: Icon(Icons.explore_outlined, size: 24),
        activeIcon: Icon(Icons.explore, size: 24),
        label: 'Discover',
        tooltip: 'Discover monasteries',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.map_outlined, size: 24),
        activeIcon: Icon(Icons.map, size: 24),
        label: 'Map',
        tooltip: 'Interactive map',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.view_in_ar_outlined, size: 24),
        activeIcon: Icon(Icons.view_in_ar, size: 24),
        label: '360° Tour',
        tooltip: '360° virtual tours',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.calendar_today_outlined, size: 24),
        activeIcon: Icon(Icons.calendar_today, size: 24),
        label: 'Booking',
        tooltip: 'Book visits',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.person_outline, size: 24),
        activeIcon: Icon(Icons.person, size: 24),
        label: 'Profile',
        tooltip: 'User profile',
      ),
    ];
  }

  void _handleNavigation(BuildContext context, int index) {
    final routes = [
      '/home-discovery-screen',
      '/interactive-map-screen',
      '/360-tour-player-screen',
      '/booking-flow-screen',
      '/user-profile-screen',
    ];

    if (index < routes.length) {
      Navigator.pushNamed(context, routes[index]);
    }
  }
}

/// Floating bottom bar variant for immersive experiences
class CustomFloatingBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;
  final bool isVisible;

  const CustomFloatingBottomBar({
    super.key,
    required this.currentIndex,
    this.onTap,
    this.isVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (!isVisible) return const SizedBox.shrink();

    return Positioned(
      bottom: 24,
      left: 24,
      right: 24,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: colorScheme.surface.withAlpha(242),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withAlpha(51),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: _buildFloatingItems(context, colorScheme),
        ),
      ),
    );
  }

  List<Widget> _buildFloatingItems(
      BuildContext context, ColorScheme colorScheme) {
    final items = [
      _FloatingNavItem(
        icon: Icons.explore_outlined,
        activeIcon: Icons.explore,
        isActive: currentIndex == 0,
        onTap: () => _handleFloatingNavigation(context, 0),
        colorScheme: colorScheme,
      ),
      _FloatingNavItem(
        icon: Icons.map_outlined,
        activeIcon: Icons.map,
        isActive: currentIndex == 1,
        onTap: () => _handleFloatingNavigation(context, 1),
        colorScheme: colorScheme,
      ),
      _FloatingNavItem(
        icon: Icons.view_in_ar_outlined,
        activeIcon: Icons.view_in_ar,
        isActive: currentIndex == 2,
        onTap: () => _handleFloatingNavigation(context, 2),
        colorScheme: colorScheme,
      ),
      _FloatingNavItem(
        icon: Icons.calendar_today_outlined,
        activeIcon: Icons.calendar_today,
        isActive: currentIndex == 3,
        onTap: () => _handleFloatingNavigation(context, 3),
        colorScheme: colorScheme,
      ),
      _FloatingNavItem(
        icon: Icons.person_outline,
        activeIcon: Icons.person,
        isActive: currentIndex == 4,
        onTap: () => _handleFloatingNavigation(context, 4),
        colorScheme: colorScheme,
      ),
    ];

    return items;
  }

  void _handleFloatingNavigation(BuildContext context, int index) {
    final routes = [
      '/home-discovery-screen',
      '/interactive-map-screen',
      '/360-tour-player-screen',
      '/booking-flow-screen',
      '/user-profile-screen',
    ];

    if (index < routes.length) {
      Navigator.pushNamed(context, routes[index]);
    }
    onTap?.call(index);
  }
}

class _FloatingNavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;
  final ColorScheme colorScheme;

  const _FloatingNavItem({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color:
              isActive ? colorScheme.primary.withAlpha(26) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Icon(
          isActive ? activeIcon : icon,
          size: 24,
          color: isActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Minimal bottom bar for 360° tour experience
class CustomTourBottomBar extends StatelessWidget {
  final VoidCallback? onInfoTap;
  final VoidCallback? onBookingTap;
  final VoidCallback? onShareTap;
  final bool isVisible;

  const CustomTourBottomBar({
    super.key,
    this.onInfoTap,
    this.onBookingTap,
    this.onShareTap,
    this.isVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (!isVisible) return const SizedBox.shrink();

    return Positioned(
      bottom: 32,
      left: 24,
      right: 24,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: colorScheme.surface.withAlpha(230),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withAlpha(38),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _TourActionButton(
              icon: Icons.info_outline,
              label: 'Info',
              onTap: onInfoTap ??
                  () =>
                      Navigator.pushNamed(context, '/monastery-detail-screen'),
              colorScheme: colorScheme,
            ),
            _TourActionButton(
              icon: Icons.calendar_today_outlined,
              label: 'Book',
              onTap: onBookingTap ??
                  () => Navigator.pushNamed(context, '/booking-flow-screen'),
              colorScheme: colorScheme,
            ),
            _TourActionButton(
              icon: Icons.share_outlined,
              label: 'Share',
              onTap: onShareTap ??
                  () {
                    // Share functionality
                  },
              colorScheme: colorScheme,
            ),
          ],
        ),
      ),
    );
  }
}

class _TourActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final ColorScheme colorScheme;

  const _TourActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: colorScheme.onSurface,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
