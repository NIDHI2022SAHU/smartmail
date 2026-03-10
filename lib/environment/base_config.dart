abstract class BaseConfig {
  String get apiHost;
  String get ueKey;
  String get cbcKey;
  String get appType;
}

class DevConfig implements BaseConfig {
  @override
  String get apiHost =>
      "https://...";


  @override
  String get ueKey => "c..";

  @override
  // String get cbcKey => "560A18CD-6346-4CF0-A2E8-671F9B6B9EA9";
  // @override
  String get cbcKey => "4...";

  @override
  String get appType => "UAT_Android";
}

class UATConfig implements BaseConfig {
  @override
  String get apiHost =>
      "https://...";

  @override
  String get ueKey => "c..";

  @override
  // String get cbcKey => "560A18CD-6346-4CF0-A2E8-671F9B6B9EA9";
  String get cbcKey => "4..";

  @override
  String get appType => "UAT_Android";
}

class ProdConfig implements BaseConfig {
  @override
  String get apiHost =>
      "https://...";

  @override
  String get ueKey => "6b..";

  @override
  String get cbcKey => "4..";

  @override
  String get appType => "PROD_Android";
}
