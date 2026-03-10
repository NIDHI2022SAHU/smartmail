import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

AndroidOptions _getAndroidOptions() => const AndroidOptions(
      encryptedSharedPreferences: true,
    );

IOSOptions _getIOSOptions() => const IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    );

class SessionManager {
  static Future<bool> setStringOld(String key, String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(key, value);
  }

  static Future<bool> setString(String key, String value) async {
    final storage = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
    final result = await storage.write(key: key, value: value);
    return true;
  }

  static Future<String?> getStringOld(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? result = prefs.getString(key);
    if (result == null) {
      return "";
    }
    return result;
  }

  static Future<String?> getString(String key) async {
    try {
      final storage = FlutterSecureStorage(
        aOptions: _getAndroidOptions(),
        iOptions: _getIOSOptions(),
      );
      String? value = await storage.read(key: key);
      if (value == null || value.isEmpty) {
        return "";
      }
      //UserExperiorHelper.userExperiorLogMessage("Session Manager Success");
      return value;
    } catch (error) {
     // UserExperiorHelper.userExperiorLogMessage("Session Manager catch");
      return "";
    }
  }

  static Future<bool> removeOld(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.remove(key);
  }

  static Future<bool> remove(String key) async {
    final storage = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
    await storage.delete(key: key);
    return true;
  }
}
