import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:intl/intl.dart';
import 'package:memory_info/memory_info.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:smartmail/utilities/size_config.dart';
import '../constants/strings.dart';
import 'logger.dart';

class Helper {
  static String formatHHMMSS(int seconds) {
    int hours = (seconds / 3600).truncate();
    seconds = (seconds % 3600).truncate();
    int minutes = (seconds / 60).truncate();

    String hoursStr = (hours).toString().padLeft(2, '0');
    String minutesStr = (minutes).toString().padLeft(2, '0');
    String secondsStr = (seconds % 60).toString().padLeft(2, '0');

    if (hours == 0) {
      return "$minutesStr:$secondsStr";
    }

    return "$hoursStr:$minutesStr:$secondsStr";
  }

  static bool isStringEmpty(String? input) {
    if (input == null) {
      return true;
    }
    if (input.isEmpty) {
      return true;
    }

    return false;
  }

  static String getCurrentDate(String format) {
    final DateTime now = DateTime.now();

    DateFormat dateFormat = DateFormat(format);
    final String formatted = dateFormat.format(now);
    Logger.doLog("Date : $formatted");

    return formatted;
  }

  static String getCurrentDateTime(String format) {
    final DateTime now = DateTime.now();

    DateFormat dateFormat = DateFormat(format);
    final String formatted = dateFormat.format(now);
    Logger.doLog("Date : $formatted");

    return formatted;
  }

  static String getInitials(String name) {
    if (name.isEmpty) {
      return "";
    }

    var words = name.split(" ");
    String initials = "";
    for (var element in words) {
      initials = "$initials${element[0].toUpperCase()}";
    }
    if (initials.length > 2) {
      String first = initials[0];
      String last = initials[initials.length - 1];
      initials = first + last;
    }

    return initials.trim();
  }

  static String convertDateFormat(String originalDate) {
    DateFormat dateFormatOriginal = DateFormat('yyyy-MM-dd');
    final date = dateFormatOriginal.parse(originalDate);
    DateFormat dateFormatConverted = DateFormat('dd MMM yyyy');
    final convertedDate = dateFormatConverted.format(date);
    return convertedDate;
  }

  static String convertTimeFormat(String originalTime) {
    Logger.doLog("originalTime $originalTime");
    DateFormat dateFormatOriginal = DateFormat('HH:mm');
    final date = dateFormatOriginal.parse(originalTime);
    DateFormat dateFormatConverted = DateFormat('hh:mm aa');
    final convertedDate = dateFormatConverted.format(date);
    return convertedDate;
  }

  static String convertDateFormatToFormat(
      String originalDate, String toFormat) {
    try {
      DateFormat dateFormatOriginal = DateFormat('yyyy-MM-dd');
      final date = dateFormatOriginal.parse(originalDate);
      DateFormat dateFormatConverted = DateFormat(toFormat);
      final convertedDate = dateFormatConverted.format(date);
      return convertedDate;
    } catch (e) {
      return "";
    }
  }

  static String convertDateFormatToFormatSuffix(
      String originalDate, String toFormat) {
    DateFormat dateFormatOriginal = DateFormat('yyyy-MM-dd');
    final date = dateFormatOriginal.parse(originalDate);
    DateFormat dateFormatConverted = DateFormat(toFormat);
    final convertedDate = dateFormatConverted.format(date);
    return convertedDate;
  }

  static String convertTimeFormatToFormat(
      String originalDate, String toFormat) {
    DateFormat dateFormatOriginal = DateFormat('HH:mm');
    final date = dateFormatOriginal.parse(originalDate);
    DateFormat dateFormatConverted = DateFormat(toFormat);
    final convertedDate = dateFormatConverted.format(date);
    return convertedDate;
  }

  static String convertUTCToLocal(String originalDate) {
    DateFormat dateFormatOriginal = DateFormat('yyyy-MM-dd HH:mm:ss');
    final date = dateFormatOriginal.parse(originalDate, true).toLocal();
    DateFormat dateFormatConverted = DateFormat('dd MMM yyyy hh:mm aa');
    final convertedDate = dateFormatConverted.format(date);
    return convertedDate;
  }

  static String todayDate() {
    try {
      DateFormat dateFormatStart = DateFormat('yyyy-MM-dd');

      final DateTime now = DateTime.now();
      final String today = dateFormatStart.format(now);

      return today;
    } catch (error) {
      Logger.doLog("todayDate $error");
      return "";
    }
  }

  static bool isUrl(final String? url) {
    if (url != null && url.toLowerCase().startsWith("http")) {
      return true;
    }
    return false;
  }

  static Future<String> getAppversion() async {
    var appVersion = "";
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion = packageInfo.version;

    return appVersion;
  }

  // static Future<String> getAppversionCode() async {
  //   var appVersion = "";
  //   PackageInfo packageInfo = await PackageInfo.fromPlatform();
  //   appVersion = packageInfo.buildNumber;

  //   return appVersion;
  // }

  static Map<String, dynamic>? decodeJWTTOken(String? token) {
    if (token == null || token.isEmpty) {
      return null;
    }
    final parts = token.split('.');
    if (parts.length != 3) {
      return null;
    }

    final payload = _decodeBase64(parts[1]);
    if (payload == null) {
      return null;
    }
    final payloadMap = json.decode(payload);
    if (payloadMap is! Map<String, dynamic>) {
      return null;
    }

    return payloadMap;
  }

  static String? _decodeBase64(String str) {
    String output = str.replaceAll('-', '+').replaceAll('_', '/');

    switch (output.length % 4) {
      case 0:
        break;
      case 2:
        output += '==';
        break;
      case 3:
        output += '=';
        break;
      default:
        return null;
    }

    return utf8.decode(base64Url.decode(output));
  }

  static String getPlatform() {
    if (Platform.isIOS) {
      return "iOS";
    }
    return "Android";
  }

  static bool isValidEmail(String email) {
    bool valid = RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")

// bool valid = RegExp(
//             r"([!#-'*+/-9=?A-Z^-~-]+(\.[!#-'*+/-9=?A-Z^-~-]+)*|\"\(\[\]!#-[^-~ \t]|(\\[\t -~]))+\")@([!#-'*+/-9=?A-Z^-~-]+(\.[!#-'*+/-9=?A-Z^-~-]+)*|\[[\t -Z^-~]*])")

        .hasMatch(email);
    Logger.doLog("isValidEmail $valid");
    return valid;
  }

  static bool isStringNull(String? input) {
    if (input == null) {
      return true;
    }
    if (input.isEmpty || input.toLowerCase() == 'null') {
      return true;
    }

    return false;
  }

  static String checkStringReturnVal(String? input) {
    if (input == null) {
      return "N/A";
    }
    if (input.isEmpty || input.toLowerCase() == 'null') {
      return "N/A";
    }

    return input;
  }

  static String formatedTimeFromMillis(int millis) {
    var time = "";
    try {
      var dt = DateTime.fromMillisecondsSinceEpoch(millis);
      time =
          DateFormat('dd MMM yyyy hh:mm a').format(dt); // 12/31/2000, 10:00 PM
    } catch (error) {
      time = "N/A";
    }
    return time;
  }

  static Future<Map<String, String>> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

    Map<String, String> deviceInfo = <String, String>{};

    try {
      if (Platform.isAndroid) {
        var androidInfo = await deviceInfoPlugin.androidInfo;
        String osVersion = androidInfo.version.release;
        String apiLevel = androidInfo.version.sdkInt.toString();
        String manufacture = androidInfo.manufacturer;
        String model = androidInfo.model;
        String deviceId = androidInfo.id;
        String buildType = androidInfo.tags;
        String availableRam = KEY_EMPTY;
        String availableStorage = KEY_EMPTY;
        String deviceResolution =
            "${SizeConfig.screenWidth * SizeConfig.screenHeight}";

        var storageInfo = await getMemoryInfo();
        if (storageInfo.isNotEmpty) {
          if (storageInfo[txtAvailableRam] != null) {
            availableRam = storageInfo[txtAvailableRam];
          }
          if (storageInfo[txtAvailableStorage] != null) {
            availableStorage = storageInfo[txtAvailableStorage];
          }
        }

        deviceInfo = {
          txtOsVersion: osVersion,
          txtApiLevel: apiLevel,
          txtManufacture: manufacture,
          txtModel: model,
          txtDeviceId: deviceId,
          txtDeviceResolution: deviceResolution,
          txtBuildType: buildType,
          txtAvailableRam: availableRam,
          txtAvailableStorage: availableStorage
        };
        Logger.doLog("deviceInfo ${deviceInfo.toString()}");
      }
    } catch (e) {
      Logger.doLog("getDeviceInfo - Exception : ${e.toString()}");
    }

    return deviceInfo;
  }

  static Future<Map<String, dynamic>> getMemoryInfo() async {
    Memory? memory;
    DiskSpace? diskSpace;
    Map<String, dynamic> storageInfo = <String, dynamic>{};
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    try {
      memory = await MemoryInfoPlugin().memoryInfo;
      diskSpace = await MemoryInfoPlugin().diskSpace;
    } catch (e) {
      Logger.doLog('getMemoryInfo - ${e.toString()}');
    }

    if (memory != null || diskSpace != null) {
      storageInfo.addAll({
        txtAvailableRam: memory?.freeMem.toString(),
        txtAvailableStorage: diskSpace?.freeSpace.toString()
      });
    }
    return storageInfo;
  }
}
