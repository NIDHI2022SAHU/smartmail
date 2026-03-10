import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '../controllers/dashboard_controller.dart';
import '../controllers/login_controller.dart';
import '../screens/dashboard_screen.dart';
import '../screens/login_screen.dart';
import '../utilities/logger.dart';

class AppNavigation {
  AppNavigation._();
  static GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();
  static const String initialRoute = "/";
  static const String dashboardScreenRoute = "/dashboardScreen";
  static const String signUpRoute = "/signUp";
  static const String loginRoute = "/login";

  static Map<String, Widget Function(BuildContext)> appRoutes = {
    dashboardScreenRoute: (context) => const DashboardScreen(),
    loginRoute: (context) => const LoginScreen(),
  };

  static final defaultRoute = MaterialPageRoute(
    builder: (_) => Container(
      color: Colors.yellow,
    ),
  );

  static onGenerateRout(RouteSettings settings) {
    Logger.doLog("onGenerateRoute ${settings.name}");
    const transitionDuration = 500;
    switch (settings.name) {
      case AppNavigation.initialRoute:
        break;
      case AppNavigation.dashboardScreenRoute:
        Logger.doLog("dashboardScreenRoute PageRouteBuilder");
        return PageTransition(
          duration: const Duration(
            milliseconds: transitionDuration,
          ),
          child: ChangeNotifierProvider(
            create: (context) => DashboardController(
              settings.arguments,
            ),
            child: const DashboardScreen(),
          ),
          type: PageTransitionType.rightToLeft,
        );
      case AppNavigation.loginRoute:
        Logger.doLog("loginRoute PageRouteBuilder");
        return PageTransition(
          duration: const Duration(
            milliseconds: transitionDuration,
          ),
          child: ChangeNotifierProvider(
            create: (context) => LoginController(
              settings.arguments,
            ),
            child: const LoginScreen(),
          ),
          type: PageTransitionType.rightToLeft,
        );
      default:
        return AppNavigation.defaultRoute;
    }
    return AppNavigation.defaultRoute;
  }
}
