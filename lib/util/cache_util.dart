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
  static const String _CARRIER_CODE_KEY = "carrier_code_key";
  static const String _CARRIER_NAME_KEY = "carrier_name_key";
  static const String PERSONINFO = "person_info";
  Map<String, dynamic> _commonParamCache = <String, dynamic>{};
  static const String FILES_PATH = "files_path";
  static const String ACCOUNT_NAME_KEY = "account_name_key";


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


  Map<dynamic, dynamic> getPersoninfo(){
     if (_commonParamCache.containsKey(PERSONINFO)) {
      return _commonParamCache[PERSONINFO];
    }
    return null;
  }

  void putCarrierCode(String code) {
    _commonParamCache[_CARRIER_CODE_KEY] = code;
  }

  String getCarrierCode() {
    if (_commonParamCache.containsKey(_CARRIER_CODE_KEY)) {
      return _commonParamCache[_CARRIER_CODE_KEY];
    }
    return null;
  }

  void putCarrierName(String name) {
    _commonParamCache[_CARRIER_NAME_KEY] = name;
  }

  String getCarrierName() {
    if (_commonParamCache.containsKey(_CARRIER_NAME_KEY)) {
      return _commonParamCache[_CARRIER_NAME_KEY];
    }
    return null;
  }

  String getFilesPath() {
    if (_commonParamCache.containsKey(FILES_PATH)) {
      return _commonParamCache[FILES_PATH];
    }
    return "";
  }

  void putAccountName(String name) {
    _commonParamCache[ACCOUNT_NAME_KEY] = name;
  }

  String getAccountName() {
    if (_commonParamCache.containsKey(ACCOUNT_NAME_KEY)) {
      return _commonParamCache[ACCOUNT_NAME_KEY];
    }
    return null;
  }

}
