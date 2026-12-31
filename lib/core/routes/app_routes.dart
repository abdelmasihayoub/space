import 'package:flutter/material.dart';
import '../../models/planet_model.dart';
import '../../screens/details_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/intro_screen.dart';

class AppRoutes {
  static const String intro = '/';
  static const String home = '/home';
  static const String details = '/details';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case intro:
        return MaterialPageRoute(builder: (_) => const IntroScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case details:
        final planet = settings.arguments as PlanetModel;
        return MaterialPageRoute(
          builder: (_) => DetailsScreen(planet: planet),
        );
      default:
        return MaterialPageRoute(builder: (_) => const IntroScreen());
    }
  }
}