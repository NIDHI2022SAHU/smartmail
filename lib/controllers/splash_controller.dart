import 'dart:async';
import 'dart:io';

import '../constants/strings.dart';
import '../navigations/navigation.dart';
import '../sessionmanager/session_manager.dart';
import '../utilities/dialog_helper.dart';
import '../utilities/helper.dart';
import '../utilities/logger.dart';
import '../utilities/userExperiorHelper.dart';
import 'base_controller.dart';

class SplashController extends BaseController {
  String name = "Jaymin";
  String appVersion = "";

  SplashController() {
    Logger.doLog("SplashController : initState SplashController");
    initState();
  }
  @override
  void dispose() {
    super.dispose();
    Logger.doLog("SplashController : dispose");
  }

  void initState() async {
    try {
      appVersion = await Helper.getAppversion();
      notifyListeners();
      Logger.doLog("SplashController : initState");
      final result = await isRooted();
      if (result) {
        DialogHelper.showToast("This device is rooted");
        Future.delayed(const Duration(milliseconds: 1500), () {
          exit(0);
        });
        // Navigator.of(AppNavigation.navKey.currentContext!);
      } else {
        Future.delayed(
          const Duration(milliseconds: 4000),
          (() async {
            Logger.doLog("SplashController : Duration");
            UserExperiorHelper.userExperiorLogMessage(
                "SplashScreen : Duration");
            final userRole = await SessionManager.getString(
              PREF_KEY_USER_ROLE,
            );
            if (Helper.isStringNull(userRole)) {
              UserExperiorHelper.userExperiorLogMessage(
                  "SplashScreen : Navigate to Login");
              unawaited(pushNamedRemoveNavigation(
                AppNavigation.navKey.currentContext!,
                AppNavigation.loginRoute,
                arguments: "Hi Login!",
              ));
            } else {
              UserExperiorHelper.userExperiorLogMessage(
                  "SplashScreen : Navigate to Dashboard");
              unawaited(pushNamedRemoveNavigation(
                AppNavigation.navKey.currentContext!,
                AppNavigation.dashboardScreenRoute,
                arguments: "Hi Login!",
              ));
            }
          }),
        );
      }
    } catch (error) {
      UserExperiorHelper.userExperiorLogMessage("Splashscreen cache Error");
      UserExperiorHelper.userExperiorLogMessage(
          "Splashscreen:-  ${error.toString()}");
    }
  }
}
