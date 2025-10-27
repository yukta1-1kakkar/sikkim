import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/hero_carousel_widget.dart';
import './widgets/interactive_map_section_widget.dart';
import './widgets/monastery_card_widget.dart';
import './widgets/search_header_widget.dart';

class HomeDiscoveryScreen extends StatefulWidget {
  const HomeDiscoveryScreen({super.key});

  @override
  State<HomeDiscoveryScreen> createState() => _HomeDiscoveryScreenState();
}

class _HomeDiscoveryScreenState extends State<HomeDiscoveryScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  String? _selectedLocation;
  String? _selectedLanguage;
  String? _selectedCategory;
  bool _isRefreshing = false;

  // Mock data for featured monasteries
  final List<Map<String, dynamic>> _featuredMonasteries = [
    {
      "id": 1,
      "name": "Rumtek Monastery",
      "location": "Gangtok, Sikkim",
      "description":
          "The largest monastery in Sikkim, known for its golden stupa and traditional architecture.",
      "image":
          "https://images.unsplash.com/photo-1637081327869-cce99bcc1ea7",
      "semanticLabel":
          "Traditional Buddhist monastery with golden roofs and prayer flags against mountain backdrop",
      "rating": 4.8,
      "distance": "2.5 km",
      "has360Tour": true,
      "hasAudioGuide": true,
      "hasOfflineContent": true,
    },
    {
      "id": 2,
      "name": "Pemayangtse Monastery",
      "location": "Pelling, Sikkim",
      "description":
          "One of the oldest monasteries in Sikkim with stunning views of Kanchenjunga.",
      "image":
          "https://images.unsplash.com/photo-1662573930276-551431f47564",
      "semanticLabel":
          "Ancient monastery perched on hillside with snow-capped mountains in background",
      "rating": 4.7,
      "distance": "15.2 km",
      "has360Tour": true,
      "hasAudioGuide": true,
      "hasOfflineContent": false,
    },
    {
      "id": 3,
      "name": "Tashiding Monastery",
      "location": "Tashiding, Sikkim",
      "description":
          "Sacred monastery on a hilltop, believed to cleanse sins of pilgrims.",
      "image": "https://images.unsplash.com/photo-1681582383540-f5e4241134b2",
      "semanticLabel":
          "Hilltop monastery with white walls and colorful prayer flags fluttering in wind",
      "rating": 4.6,
      "distance": "22.8 km",
      "has360Tour": true,
      "hasAudioGuide": false,
      "hasOfflineContent": true,
    },
  ];

  // Mock data for nearby monasteries
  final List<Map<String, dynamic>> _nearbyMonasteries = [
    {
      "id": 4,
      "name": "Enchey Monastery",
      "location": "Gangtok, Sikkim",
      "description":
          "Beautiful monastery with intricate murals and peaceful gardens.",
      "image":
          "https://images.unsplash.com/photo-1727740436885-45e203e7167b",
      "semanticLabel":
          "Monastery courtyard with ornate decorations and monks in red robes",
      "rating": 4.5,
      "distance": "1.2 km",
      "has360Tour": false,
      "hasAudioGuide": true,
      "hasOfflineContent": false,
    },
    {
      "id": 5,
      "name": "Do Drul Chorten",
      "location": "Gangtok, Sikkim",
      "description":
          "Important stupa surrounded by prayer wheels and meditation halls.",
      "image":
          "https://images.unsplash.com/photo-1733939082594-7bb69a853c53",
      "semanticLabel":
          "White Buddhist stupa with golden spire surrounded by colorful prayer flags",
      "rating": 4.4,
      "distance": "3.1 km",
      "has360Tour": true,
      "hasAudioGuide": false,
      "hasOfflineContent": true,
    },
    {
      "id": 6,
      "name": "Hanuman Tok",
      "location": "Gangtok, Sikkim",
      "description":
          "Temple dedicated to Lord Hanuman with panoramic valley views.",
      "image": "https://images.unsplash.com/photo-1524414520-1e6be40a4251",
      "semanticLabel":
          "Small temple on mountain peak with prayer flags and valley view below",
      "rating": 4.3,
      "distance": "7.5 km",
      "has360Tour": false,
      "hasAudioGuide": true,
      "hasOfflineContent": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildTabBar(theme, colorScheme),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildHomeTab(),
                  _buildMapTab(),
                  _buildProfileTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorColor: colorScheme.primary,
        indicatorWeight: 2,
        labelColor: colorScheme.primary,
        unselectedLabelColor: colorScheme.onSurfaceVariant,
        labelStyle: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 14.sp,
        ),
        unselectedLabelStyle: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
        ),
        tabs: const [
          Tab(text: 'Home'),
          Tab(text: 'Map'),
          Tab(text: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: AppTheme.lightTheme.colorScheme.primary,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: SearchHeaderWidget(
              searchController: _searchController,
              onSearchTap: _handleSearchTap,
              onLocationTap: _handleLocationFilter,
              onLanguageTap: _handleLanguageFilter,
              onCategoryTap: _handleCategoryFilter,
              selectedLocation: _selectedLocation,
              selectedLanguage: _selectedLanguage,
              selectedCategory: _selectedCategory,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 2.h),
          ),
          SliverToBoxAdapter(
            child: HeroCarouselWidget(
              featuredMonasteries: _featuredMonasteries,
              onMonasteryTap: _handleMonasteryTap,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 3.h),
          ),
          SliverToBoxAdapter(
            child: _buildFeaturedSection(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 3.h),
          ),
          SliverToBoxAdapter(
            child: InteractiveMapSectionWidget(
              monasteries: _nearbyMonasteries,
              onViewFullMap: _handleViewFullMap,
              onMonasteryTap: _handleMonasteryTap,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 4.h),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection() {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Featured Monasteries',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 18.sp,
                      ),
                    ),
                    Text(
                      'Discover the most sacred places',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, '/monastery-detail-screen'),
                child: Text(
                  'See All',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 32.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: 4.w),
            itemCount: _featuredMonasteries.length,
            itemBuilder: (context, index) {
              final monastery = _featuredMonasteries[index];
              return MonasteryCardWidget(
                monastery: monastery,
                onTap: () => _handleMonasteryTap(monastery),
                onSave: () => _handleSaveMonastery(monastery),
                onShare: () => _handleShareMonastery(monastery),
                onDownload: () => _handleDownloadMonastery(monastery),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMapTab() {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'map',
            color: theme.colorScheme.primary,
            size: 64,
          ),
          SizedBox(height: 2.h),
          Text(
            'Interactive Map',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Explore monasteries on the map',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),
          ElevatedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/interactive-map-screen'),
            child: const Text('Open Full Map'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'person',
            color: theme.colorScheme.primary,
            size: 64,
          ),
          SizedBox(height: 2.h),
          Text(
            'User Profile',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Manage your preferences and downloads',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),
          ElevatedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/user-profile-screen'),
            child: const Text('View Profile'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate network refresh
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });
  }

  void _handleSearchTap() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSearchOverlay(),
    );
  }

  Widget _buildSearchOverlay() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      height: 80.h,
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 10.w,
            height: 0.5.h,
            margin: EdgeInsets.only(top: 2.h),
            decoration: BoxDecoration(
              color: colorScheme.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4.w),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search monasteries, locations...',
                prefixIcon: CustomIconWidget(
                  iconName: 'search',
                  color: colorScheme.onSurfaceVariant,
                  size: 20,
                ),
                suffixIcon: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CustomIconWidget(
                    iconName: 'close',
                    color: colorScheme.onSurfaceVariant,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              children: [
                Text(
                  'Recent Searches',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                _buildRecentSearchItem('Rumtek Monastery'),
                _buildRecentSearchItem('Gangtok monasteries'),
                _buildRecentSearchItem('Buddhist temples'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSearchItem(String search) {
    final theme = Theme.of(context);

    return ListTile(
      leading: CustomIconWidget(
        iconName: 'history',
        color: theme.colorScheme.onSurfaceVariant,
        size: 20,
      ),
      title: Text(search),
      trailing: CustomIconWidget(
        iconName: 'north_west',
        color: theme.colorScheme.onSurfaceVariant,
        size: 16,
      ),
      onTap: () {
        _searchController.text = search;
        Navigator.pop(context);
      },
    );
  }

  void _handleLocationFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterBottomSheet(
        'Select Location',
        ['All Locations', 'Gangtok', 'Pelling', 'Tashiding', 'Yuksom'],
        _selectedLocation,
        (value) => setState(
            () => _selectedLocation = value == 'All Locations' ? null : value),
      ),
    );
  }

  void _handleLanguageFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterBottomSheet(
        'Select Language',
        ['All Languages', 'English', 'Hindi', 'Nepali'],
        _selectedLanguage,
        (value) => setState(
            () => _selectedLanguage = value == 'All Languages' ? null : value),
      ),
    );
  }

  void _handleCategoryFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterBottomSheet(
        'Select Category',
        ['All Categories', 'Monastery', 'Stupa', 'Temple', 'Meditation Center'],
        _selectedCategory,
        (value) => setState(
            () => _selectedCategory = value == 'All Categories' ? null : value),
      ),
    );
  }

  Widget _buildFilterBottomSheet(
    String title,
    List<String> options,
    String? selectedValue,
    Function(String) onSelect,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ...options.map((option) => ListTile(
                title: Text(option),
                trailing: selectedValue == option ||
                        (selectedValue == null && option.startsWith('All'))
                    ? CustomIconWidget(
                        iconName: 'check',
                        color: theme.colorScheme.primary,
                        size: 20,
                      )
                    : null,
                onTap: () {
                  onSelect(option);
                  Navigator.pop(context);
                },
              )),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  void _handleMonasteryTap(Map<String, dynamic> monastery) {
    Navigator.pushNamed(context, '/monastery-detail-screen');
  }

  void _handleSaveMonastery(Map<String, dynamic> monastery) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${monastery["name"]} saved to favorites'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleShareMonastery(Map<String, dynamic> monastery) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing ${monastery["name"]}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleDownloadMonastery(Map<String, dynamic> monastery) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading ${monastery["name"]} for offline use'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleViewFullMap() {
    Navigator.pushNamed(context, '/interactive-map-screen');
  }
}
