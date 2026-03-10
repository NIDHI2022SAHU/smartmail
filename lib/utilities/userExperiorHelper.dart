import 'package:user_experior/user_experior.dart';
import '../environment/base_config.dart';
import '../environment/environment.dart';
import 'logger.dart';

class UserExperiorHelper {
  static final UserExperior _userExperior = UserExperior();

  static void init() {
    try {
      if (Environment().config is! DevConfig) {
        _userExperior.startRecording(Environment().config.ueKey);
      }
    } catch (e) {
      Logger.doLog("UserExperior init Exception:- ${e.toString()}");
    }
  }

  static void userExperiorLogMessage(String strMessage) {
    try {
      if (Environment().config is! DevConfig) {
        _userExperior.logMessage(strMessage.substring(0, 148));
      }
    } catch (e) {
      Logger.doLog("UserExperior LogMessage Exception:- ${e.toString()}");
    }
  }

  static void userExperiorSetUserIdentifier(String strMessage) {
    try {
      if (Environment().config is! DevConfig) {
        _userExperior.setUserIdentifier(strMessage);
      }
    } catch (e) {
      Logger.doLog("UserExperior SetUserIdentifier Exception:- ${e.toString()}");
    }
  }
}
