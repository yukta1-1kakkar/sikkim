import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/map_filter_bottom_sheet_widget.dart';
import './widgets/monastery_bottom_sheet_widget.dart';
import './widgets/monastery_list_view_widget.dart';

class InteractiveMapScreen extends StatefulWidget {
  const InteractiveMapScreen({super.key});

  @override
  State<InteractiveMapScreen> createState() => _InteractiveMapScreenState();
}

class _InteractiveMapScreenState extends State<InteractiveMapScreen>
    with TickerProviderStateMixin {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  Map<String, dynamic>? _selectedMonastery;
  bool _isListView = false;
  bool _isLocationEnabled = false;

  final TextEditingController _searchController = TextEditingController();

  Map<String, bool> _filters = {
    'availableTours': false,
    'audioGuides': false,
    'openToday': false,
    'offlineContent': false,
  };

  // Mock data for monasteries
  final List<Map<String, dynamic>> _allMonasteries = [
    {
      'id': 1,
      'name': 'Rumtek Monastery',
      'location': 'Gangtok, Sikkim',
      'latitude': 27.3389,
      'longitude': 88.6065,
      'distance': 2.5,
      'image':
          'https://images.unsplash.com/photo-1637081327869-cce99bcc1ea7',
      'semanticLabel':
          'Traditional Tibetan Buddhist monastery with golden roofs and red walls set against mountain backdrop',
      'hasTour': true,
      'hasAudioGuide': true,
      'isOpenToday': true,
      'hasOfflineContent': true,
      'description':
          'The largest monastery in Sikkim, known for its stunning architecture and spiritual significance.',
    },
    {
      'id': 2,
      'name': 'Enchey Monastery',
      'location': 'Gangtok, Sikkim',
      'latitude': 27.3314,
      'longitude': 88.6138,
      'distance': 1.8,
      'image':
          'https://images.unsplash.com/photo-1682258635301-ecc64ea55a26',
      'semanticLabel':
          'Ancient Buddhist monastery with traditional prayer flags and ornate wooden architecture',
      'hasTour': true,
      'hasAudioGuide': false,
      'isOpenToday': true,
      'hasOfflineContent': false,
      'description':
          'A 200-year-old monastery offering panoramic views of Kanchenjunga.',
    },
    {
      'id': 3,
      'name': 'Pemayangtse Monastery',
      'location': 'Pelling, Sikkim',
      'latitude': 27.2951,
      'longitude': 88.2158,
      'distance': 15.2,
      'image':
          'https://images.unsplash.com/photo-1686238276693-ee2d9c0f836e',
      'semanticLabel':
          'Historic monastery with white walls and traditional Tibetan architecture surrounded by green hills',
      'hasTour': false,
      'hasAudioGuide': true,
      'isOpenToday': false,
      'hasOfflineContent': true,
      'description':
          'One of the oldest monasteries in Sikkim with rich historical significance.',
    },
    {
      'id': 4,
      'name': 'Tashiding Monastery',
      'location': 'West Sikkim',
      'latitude': 27.3167,
      'longitude': 88.2667,
      'distance': 22.7,
      'image':
          'https://images.unsplash.com/photo-1677409613125-5e0bc978947b',
      'semanticLabel':
          'Sacred monastery perched on hilltop with colorful prayer flags and mountain valley views',
      'hasTour': true,
      'hasAudioGuide': true,
      'isOpenToday': true,
      'hasOfflineContent': false,
      'description':
          'Sacred monastery believed to cleanse sins of pilgrims who visit.',
    },
    {
      'id': 5,
      'name': 'Dubdi Monastery',
      'location': 'Yuksom, Sikkim',
      'latitude': 27.3667,
      'longitude': 88.2167,
      'distance': 28.5,
      'image':
          'https://images.unsplash.com/photo-1695322555341-c84e6f1eda97',
      'semanticLabel':
          'Ancient stone monastery with traditional Buddhist architecture nestled in dense forest',
      'hasTour': false,
      'hasAudioGuide': false,
      'isOpenToday': true,
      'hasOfflineContent': true,
      'description':
          'The first monastery built in Sikkim, steeped in historical importance.',
    },
    {
      'id': 6,
      'name': 'Phensang Monastery',
      'location': 'Kewzing, Sikkim',
      'latitude': 27.2833,
      'longitude': 88.3167,
      'distance': 12.3,
      'image':
          'https://images.unsplash.com/photo-1683195169273-538cbff2c9ca',
      'semanticLabel':
          'Peaceful monastery with red and gold decorations and traditional Buddhist stupas',
      'hasTour': true,
      'hasAudioGuide': false,
      'isOpenToday': false,
      'hasOfflineContent': false,
      'description':
          'A serene monastery known for its meditation retreats and peaceful atmosphere.',
    },
  ];

  List<Map<String, dynamic>> get _filteredMonasteries {
    return _allMonasteries.where((monastery) {
      if (_filters['availableTours']! && !(monastery['hasTour'] as bool))
        return false;
      if (_filters['audioGuides']! && !(monastery['hasAudioGuide'] as bool))
        return false;
      if (_filters['openToday']! && !(monastery['isOpenToday'] as bool))
        return false;
      if (_filters['offlineContent']! &&
          !(monastery['hasOfflineContent'] as bool)) return false;
      return true;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      setState(() {
        _isLocationEnabled = true;
      });
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _currentPosition = position;
      });

      if (_mapController != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(position.latitude, position.longitude),
          ),
        );
      }
    } catch (e) {
      // Handle location error silently
    }
  }

  Set<Marker> _buildMarkers() {
    return _filteredMonasteries.map((monastery) {
      return Marker(
        markerId: MarkerId(monastery['id'].toString()),
        position: LatLng(
          monastery['latitude'] as double,
          monastery['longitude'] as double,
        ),
        onTap: () {
          setState(() {
            _selectedMonastery = monastery;
          });
        },
        icon: BitmapDescriptor.defaultMarkerWithHue(
          _getMarkerHue(monastery),
        ),
      );
    }).toSet();
  }

  double _getMarkerHue(Map<String, dynamic> monastery) {
    final hasTour = monastery['hasTour'] as bool? ?? false;
    final hasAudio = monastery['hasAudioGuide'] as bool? ?? false;
    final hasOfflineContent = monastery['hasOfflineContent'] as bool? ?? false;

    if (hasTour && hasAudio && hasOfflineContent) {
      return BitmapDescriptor.hueOrange; // Premium features
    } else if (hasTour || hasAudio) {
      return BitmapDescriptor.hueBlue; // Available tours
    } else {
      return BitmapDescriptor.hueRed; // Basic info
    }
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MapFilterBottomSheetWidget(
        currentFilters: _filters,
        onFiltersChanged: (newFilters) {
          setState(() {
            _filters = newFilters;
            _selectedMonastery = null;
          });
        },
      ),
    );
  }

  void _showListView() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SizedBox(
        height: 80.h,
        child: MonasteryListViewWidget(
          monasteries: _filteredMonasteries,
          onMonasteryTap: (monastery) {
            setState(() {
              _selectedMonastery = monastery;
            });
            Navigator.pop(context);

            if (_mapController != null) {
              _mapController!.animateCamera(
                CameraUpdate.newLatLng(
                  LatLng(
                    monastery['latitude'] as double,
                    monastery['longitude'] as double,
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Monastery Map',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/user-profile-screen'),
            icon: CustomIconWidget(
              iconName: 'person_outline',
              color: colorScheme.onSurface,
              size: 24,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
              if (_currentPosition != null) {
                controller.animateCamera(
                  CameraUpdate.newLatLng(
                    LatLng(_currentPosition!.latitude,
                        _currentPosition!.longitude),
                  ),
                );
              }
            },
            initialCameraPosition: const CameraPosition(
              target: LatLng(27.3389, 88.6065), // Rumtek Monastery
              zoom: 12.0,
            ),
            markers: _buildMarkers(),
            myLocationEnabled: _isLocationEnabled,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            onTap: (_) {
              setState(() {
                _selectedMonastery = null;
              });
            },
          ),

          // Search bar
          Positioned(
            top: 2.h,
            left: 4.w,
            right: 4.w,
            child: Container(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search monasteries...',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'search',
                      color: colorScheme.onSurfaceVariant,
                      size: 20,
                    ),
                  ),
                  suffixIcon: IconButton(
                    onPressed: _showFilterBottomSheet,
                    icon: CustomIconWidget(
                      iconName: 'tune',
                      color: colorScheme.primary,
                      size: 20,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 2.h,
                  ),
                ),
              ),
            ),
          ),

          // Control buttons
          Positioned(
            right: 4.w,
            bottom: _selectedMonastery != null ? 25.h : 15.h,
            child: Column(
              children: [
                // List view toggle
                FloatingActionButton.small(
                  onPressed: _showListView,
                  backgroundColor: colorScheme.surface,
                  foregroundColor: colorScheme.onSurface,
                  child: CustomIconWidget(
                    iconName: 'list',
                    color: colorScheme.onSurface,
                    size: 20,
                  ),
                ),

                SizedBox(height: 2.h),

                // Current location button
                FloatingActionButton.small(
                  onPressed: _isLocationEnabled
                      ? _getCurrentLocation
                      : _requestLocationPermission,
                  backgroundColor: colorScheme.primary,
                  foregroundColor: Colors.white,
                  child: CustomIconWidget(
                    iconName: 'my_location',
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),

          // Bottom sheet for selected monastery
          if (_selectedMonastery != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: MonasteryBottomSheetWidget(
                selectedMonastery: _selectedMonastery,
                onViewDetails: () {
                  Navigator.pushNamed(context, '/monastery-detail-screen');
                },
                onClose: () {
                  setState(() {
                    _selectedMonastery = null;
                  });
                },
              ),
            ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: BottomNavigationBar(
            currentIndex: 1, // Map tab is active
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: colorScheme.primary,
            unselectedItemColor: colorScheme.onSurfaceVariant,
            selectedLabelStyle: theme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: theme.textTheme.labelSmall,
            onTap: (index) {
              final routes = [
                '/home-discovery-screen',
                '/interactive-map-screen',
                '/360-tour-player-screen',
                '/booking-flow-screen',
                '/user-profile-screen',
              ];

              if (index < routes.length && index != 1) {
                Navigator.pushNamed(context, routes[index]);
              }
            },
            items: [
              BottomNavigationBarItem(
                icon: CustomIconWidget(
                  iconName: 'explore_outlined',
                  color: colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                activeIcon: CustomIconWidget(
                  iconName: 'explore',
                  color: colorScheme.primary,
                  size: 24,
                ),
                label: 'Discover',
              ),
              BottomNavigationBarItem(
                icon: CustomIconWidget(
                  iconName: 'map',
                  color: colorScheme.primary,
                  size: 24,
                ),
                label: 'Map',
              ),
              BottomNavigationBarItem(
                icon: CustomIconWidget(
                  iconName: 'view_in_ar_outlined',
                  color: colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                activeIcon: CustomIconWidget(
                  iconName: 'view_in_ar',
                  color: colorScheme.primary,
                  size: 24,
                ),
                label: '360° Tour',
              ),
              BottomNavigationBarItem(
                icon: CustomIconWidget(
                  iconName: 'calendar_today_outlined',
                  color: colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                activeIcon: CustomIconWidget(
                  iconName: 'calendar_today',
                  color: colorScheme.primary,
                  size: 24,
                ),
                label: 'Booking',
              ),
              BottomNavigationBarItem(
                icon: CustomIconWidget(
                  iconName: 'person_outline',
                  color: colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                activeIcon: CustomIconWidget(
                  iconName: 'person',
                  color: colorScheme.primary,
                  size: 24,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
