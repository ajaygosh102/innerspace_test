import 'package:app/features/dasboard/view/dashboard.dart';
import 'package:flutter/material.dart';

import '../features/splash/view/splash_page.dart';

/// [AppRouter] - A view router class which holds all the routes used in the app
/// It can be used to navigating routes using `pushNamed` method of `Navigator` class
class AppRouter {
  AppRouter._();

  static const splash = '/splash';

  static const dashBoard = '/dasBoard';



  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return getMaterialRoute(const SplashPage());

      case dashBoard:
        return getMaterialRoute(const Dashboard());

      default:
        return getMaterialRoute(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  static MaterialPageRoute getMaterialRoute(Widget child) {
    return MaterialPageRoute(builder: (_) => child);
  }
}
