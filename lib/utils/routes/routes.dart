import 'package:flutter/material.dart';

import 'package:record_digitzation_second/utils/routes/route_names.dart';

import '../../view/screens/dashboard.dart';
import '../../view/screens/home_screen.dart';
import '../../view/screens/login_screen.dart';
import '../../view/screens/scan_entry.dart';
import '../../view/screens/splash_screen.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splash:
        return MaterialPageRoute(
            builder: (buildContext) => const SplashScreen());

      case RoutesName.login:
        return MaterialPageRoute(
            builder: (buildContext) => const LoginScreen());

      case RoutesName.home:
        return MaterialPageRoute(builder: (buildContext) => const HomeScreen());

      case RoutesName.scan:
        return MaterialPageRoute(
            builder: (buildContext) => const ScanEntryScrren());
      case RoutesName.dashboard:
        return MaterialPageRoute(
            builder: (buildContext) => const DashBoardScreen());

      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text('no route defined'),
            ),
          );
        });
    }
  }
}
