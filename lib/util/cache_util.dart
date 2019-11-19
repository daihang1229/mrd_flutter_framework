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
  static const String A2_KEY = "a2_key";
  static const String ACCOUNT_KEY = "account_key";
  static const String DEVELOP_MODE_TYPE = "developMode_type";
  static const String OIL_LIST_SEARCH_HISTORY_KEY = "oil_list_search_history_key";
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

  String getOilListSearchHistory() {
    if (_commonParamCache.containsKey(OIL_LIST_SEARCH_HISTORY_KEY)) {
      return _commonParamCache[OIL_LIST_SEARCH_HISTORY_KEY];
    }
    return null;
  }

  void removeOilListSearchHistory() {
    if (_commonParamCache.containsKey(OIL_LIST_SEARCH_HISTORY_KEY)) {
       _commonParamCache.remove(OIL_LIST_SEARCH_HISTORY_KEY)
    }
  }

  void cleanCache() {
    if (_commonParamCache != null) {
      _commonParamCache.clear();
    }
  }
}
