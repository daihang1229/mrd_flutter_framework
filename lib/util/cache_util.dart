part of jd.mrd_flutter_frameworks;

class CacheUtil {
  factory CacheUtil() => _getInstance();

  static CacheUtil get instance => _getInstance();

  static CacheUtil _instance;

  static CacheUtil _getInstance() {
    if (_instance == null) {
      _instance = CacheUtil._internal();
    }
    return _instance;
  }

  static const String PIN_KEY = "pin_key";
  static const String TRUTH_PIN_KEY = "truth_pin_key";
  static const String A2_KEY = "a2_key";
  static const String ACCOUNT_KEY = "account_key";
  static const String DEVELOP_MODE_TYPE = "developMode_type";
  static const String PERSONINFO = "person_info";
  static const String FILES_PATH = "files_path";
  static const String VERSION_NAME = "version_name";
  static const String TEXT_SCALE = "text_scale";
  static const String TEXT_SCALE_IS_LARGE = "text_scale_is_large";

  Map<String, dynamic> _commonParamCache = <String, dynamic>{};

  CacheUtil._internal();

  String getPin() {
    if (_commonParamCache.containsKey(PIN_KEY)) {
      return _commonParamCache[PIN_KEY];
    }
    return null;
  }

  int getDevelopModeType() {
    if (_commonParamCache.containsKey(DEVELOP_MODE_TYPE)) {
      return _commonParamCache[DEVELOP_MODE_TYPE];
    }
    return null;
  }

  String getA2() {
    if (_commonParamCache.containsKey(A2_KEY)) {
      return _commonParamCache[A2_KEY];
    }
    return null;
  }

  void putCache(String key, dynamic value) {
    _commonParamCache[key] = value;
  }

  String getAccount() {
    if (_commonParamCache.containsKey(ACCOUNT_KEY)) {
      return _commonParamCache[ACCOUNT_KEY];
    }
    return null;
  }

  void cleanCache() {
    if (_commonParamCache != null) {
      _commonParamCache.clear();
    }
  }

  String getTruthPin() {
    if (_commonParamCache.containsKey(TRUTH_PIN_KEY)) {
      return _commonParamCache[TRUTH_PIN_KEY];
    }
    return null;
  }

  Map<dynamic, dynamic> getPersoninfo() {
    if (_commonParamCache.containsKey(PERSONINFO)) {
      return _commonParamCache[PERSONINFO];
    }
    return null;
  }

  String getFilesPath() {
    if (_commonParamCache.containsKey(FILES_PATH)) {
      return _commonParamCache[FILES_PATH];
    }
    return "";
  }

  String getVersionName() {
    if (_commonParamCache.containsKey(VERSION_NAME)) {
      return _commonParamCache[VERSION_NAME];
    }
    return "";
  }

  double getTextScale() {
    if (_commonParamCache.containsKey(TEXT_SCALE)) {
      return _commonParamCache[TEXT_SCALE];
    }
    return BaseConfigArgs.TEXT_SCALE_STANDARD;
  }
}
