import 'package:flutter/material.dart';
import 'app_localization.dart';
import 'app_localization_en.dart';
import 'app_localization_hi.dart';

class Localization with ChangeNotifier {
  factory Localization() {
    return _singleton;
  }

  Localization._internal();

  static final Localization _singleton = Localization._internal();

  static const String english = 'en';
  static const String hindi = 'hi';



  AppLocalization config = AppLocalizationEn();

  initConfig(String language) {
    config = getConfig(language);
    notifyListeners();
  }

  AppLocalization getConfig(String language) {
    switch (language) {
      case Localization.english:
        return AppLocalizationEn();
      case Localization.hindi:
        return AppLocalizationHi();
      default:
        return AppLocalizationEn();
    }
  }
}
