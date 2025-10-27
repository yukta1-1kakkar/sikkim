import 'package:flutter/material.dart';
import '../presentation/booking_flow_screen/booking_flow_screen.dart';
import '../presentation/monastery_detail_screen/monastery_detail_screen.dart';
import '../presentation/interactive_map_screen/interactive_map_screen.dart';
import '../presentation/user_profile_screen/user_profile_screen.dart';
import '../presentation/360_tour_player_screen/360_tour_player_screen.dart';
import '../presentation/home_discovery_screen/home_discovery_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String bookingFlow = '/booking-flow-screen';
  static const String monasteryDetail = '/monastery-detail-screen';
  static const String interactiveMap = '/interactive-map-screen';
  static const String userProfile = '/user-profile-screen';
  static const String tourPlayer360 = '/360-tour-player-screen';
  static const String homeDiscovery = '/home-discovery-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomeDiscoveryScreen(),
    bookingFlow: (context) => const BookingFlowScreen(),
    monasteryDetail: (context) => const MonasteryDetailScreen(),
    interactiveMap: (context) => const InteractiveMapScreen(),
    userProfile: (context) => const UserProfileScreen(),
    tourPlayer360: (context) => const TourPlayerScreen(),
    homeDiscovery: (context) => const HomeDiscoveryScreen(),
    // TODO: Add your other routes here
  };
}