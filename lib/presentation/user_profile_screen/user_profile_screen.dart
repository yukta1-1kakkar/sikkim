import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/about_section_widget.dart';
import './widgets/download_management_widget.dart';
import './widgets/language_preferences_widget.dart';
import './widgets/notification_preferences_widget.dart';
import './widgets/privacy_section_widget.dart';
import './widgets/profile_header_widget.dart';
import './widgets/subscription_section_widget.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _currentLanguage = 'en';

  // Mock user data
  final Map<String, dynamic> _userData = {
    "name": "Tenzin Norbu",
    "email": "tenzin.norbu@email.com",
    "avatar":
        "https://images.pexels.com/photos/1040880/pexels-photo-1040880.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    "joinDate": "March 2024",
    "currentPlan": "Premium",
    "planExpiry": "March 15, 2025",
  };

  // Mock download data
  final List<Map<String, dynamic>> _downloadedTours = [
    {
      "id": "tour_001",
      "name": "Rumtek Monastery",
      "size": "245",
      "downloadDate": "Oct 20, 2024",
      "thumbnail":
          "https://images.pexels.com/photos/8349886/pexels-photo-8349886.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": "tour_002",
      "name": "Enchey Monastery",
      "size": "189",
      "downloadDate": "Oct 18, 2024",
      "thumbnail":
          "https://images.pexels.com/photos/17485706/pexels-photo-17485706/free-photo-of-traditional-buddhist-temple-in-mountains.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": "tour_003",
      "name": "Pemayangtse Monastery",
      "size": "312",
      "downloadDate": "Oct 15, 2024",
      "thumbnail":
          "https://images.pexels.com/photos/6207375/pexels-photo-6207375.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
  ];

  // Notification settings
  Map<String, bool> _notificationSettings = {
    'tourUpdates': true,
    'bookingReminders': true,
    'whatsappNotifications': false,
    'culturalEvents': true,
    'promotionalOffers': false,
  };

  // Privacy settings
  Map<String, bool> _privacySettings = {
    'dataCollection': true,
    'analytics': false,
    'marketingCommunications': false,
    'locationTracking': true,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Profile',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () =>
              Navigator.pushNamed(context, '/home-discovery-screen'),
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: colorScheme.onSurface,
            size: 5.w,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _showSettingsMenu(context),
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color: colorScheme.onSurface,
              size: 6.w,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: colorScheme.primary,
          indicatorWeight: 2,
          labelColor: colorScheme.primary,
          unselectedLabelColor: colorScheme.onSurfaceVariant,
          labelStyle: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w400,
          ),
          tabs: const [
            Tab(text: 'Profile'),
            Tab(text: 'Settings'),
            Tab(text: 'About'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProfileTab(),
          _buildSettingsTab(),
          _buildAboutTab(),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile Header
          ProfileHeaderWidget(
            userName: _userData['name'],
            userEmail: _userData['email'],
            avatarUrl: _userData['avatar'],
          ),
          SizedBox(height: 1.h),
          // Subscription Section
          SubscriptionSectionWidget(
            currentPlan: _userData['currentPlan'],
            downloadLimit:
                _userData['currentPlan'].toLowerCase() == 'free' ? 3 : -1,
            downloadsUsed: _downloadedTours.length,
            planExpiry: _userData['planExpiry'],
            onUpgrade: () =>
                Navigator.pushNamed(context, '/booking-flow-screen'),
          ),
          SizedBox(height: 1.h),
          // Download Management
          DownloadManagementWidget(
            usedStorage: 0.8,
            totalStorage: 2.0,
            downloadedTours: _downloadedTours,
            onDeleteTour: _deleteTour,
            onClearAll: _clearAllDownloads,
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 1.h),
          // Language Preferences
          LanguagePreferencesWidget(
            currentLanguage: _currentLanguage,
            onLanguageChanged: _changeLanguage,
          ),
          // Notification Preferences
          NotificationPreferencesWidget(
            notificationSettings: _notificationSettings,
            onSettingChanged: _updateNotificationSetting,
          ),
          // Privacy Section
          PrivacySectionWidget(
            privacySettings: _privacySettings,
            onPrivacySettingChanged: _updatePrivacySetting,
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildAboutTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 1.h),
          AboutSectionWidget(
            appVersion: '1.2.3',
            onAccountDeletion: _handleAccountDeletion,
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  void _changeLanguage(String languageCode) {
    setState(() {
      _currentLanguage = languageCode;
    });
    // Implement actual language change logic here
  }

  void _updateNotificationSetting(String key, bool value) {
    setState(() {
      _notificationSettings[key] = value;
    });
    // Implement actual notification setting update logic here
  }

  void _updatePrivacySetting(String key, bool value) {
    setState(() {
      _privacySettings[key] = value;
    });
    // Implement actual privacy setting update logic here
  }

  void _deleteTour(String tourId) {
    setState(() {
      _downloadedTours.removeWhere((tour) => tour['id'] == tourId);
    });
  }

  void _clearAllDownloads() {
    setState(() {
      _downloadedTours.clear();
    });
  }

  void _handleAccountDeletion() {
    // Implement multi-step account deletion process
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Account Deletion Initiated'),
          content: const Text(
            'Your account deletion request has been submitted. You will receive a confirmation email within 24 hours.\n\n'
            'During this period, you can still cancel the deletion by contacting our support team.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home-discovery-screen',
                  (route) => false,
                );
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;

        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'logout',
                  color: colorScheme.error,
                  size: 6.w,
                ),
                title: Text(
                  'Sign Out',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.error,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showSignOutDialog(context);
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'help',
                  color: colorScheme.onSurface,
                  size: 6.w,
                ),
                title: Text(
                  'Help & Support',
                  style: theme.textTheme.bodyLarge,
                ),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to help screen
                },
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content:
              const Text('Are you sure you want to sign out of your account?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home-discovery-screen',
                  (route) => false,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Successfully signed out'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Sign Out',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
        );
      },
    );
  }
}
