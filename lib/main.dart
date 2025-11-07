import 'package:flutter/material.dart';
import 'package:record_digitzation_second/utils/routes/route_names.dart';
import 'package:record_digitzation_second/view/screens/dashboard.dart';
import 'package:record_digitzation_second/view/screens/home_screen.dart';
import 'package:record_digitzation_second/view/screens/login_screen.dart';
import 'package:record_digitzation_second/view/screens/scan_entry.dart';
import 'package:record_digitzation_second/view/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: RoutesName.splash,
      onGenerateRoute: (RouteSettings settings) {
        var routes = <String, WidgetBuilder>{
          RoutesName.splash: (context) => const SplashScreen(),
          RoutesName.login: (context) => const LoginScreen(),
          RoutesName.home: (context) => const HomeScreen(),
          RoutesName.scan: (context) => const ScanEntryScrren(),
          RoutesName.dashboard: (context) => const DashBoardScreen(),
        };
        WidgetBuilder? builder = routes[settings.name];
        return MaterialPageRoute(
            builder: (ctx) => builder!(ctx), settings: settings);
      },
    );
  }
}
