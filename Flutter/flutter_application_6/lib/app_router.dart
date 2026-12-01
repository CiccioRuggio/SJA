import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/destinations_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/info_screen.dart';

/// Routing centralizzato: tutte le rotte dell'app sono definite qui.
class AppRouter {
  static const String home = '/';
  static const String destinations = '/destinations';
  static const String detail = '/detail';
  static const String info = '/info';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case destinations:
        return _page(const DestinationsScreen(), settings);
      case detail:
        return _page(const DetailScreen(), settings);
      case info:
        return _page(const InfoScreen(), settings);
      case home:
      default:
        return _page(const HomeScreen(), settings);
    }
  }

  // Passare `settings` è fondamentale: è lì dentro che viaggiano gli arguments.
  static MaterialPageRoute _page(Widget screen, RouteSettings settings) {
    return MaterialPageRoute(builder: (_) => screen, settings: settings);
  }
}
