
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

  static const String _PIN_KEY = "pin_key";
  static const String _A2_KEY = "a2_key";
  static const String _ACCOUNT_KEY = "account_key";
  Map<String, String> _commonParamCache = <String, String>{};

  CacheUtil._internal();

  void putPin(String pin) {
    _commonParamCache[_PIN_KEY] = pin;
  }

  String getPin() {
    if (_commonParamCache.containsKey(_PIN_KEY)) {
      return _commonParamCache[_PIN_KEY];
    }
    return null;
  }

  void putA2(String a2) {
    _commonParamCache[_A2_KEY] = a2;
  }

  String getA2() {
    if (_commonParamCache.containsKey(_A2_KEY)) {
      return _commonParamCache[_A2_KEY];
    }
    return null;
  }

  void putAccount(String account) {
    _commonParamCache[_ACCOUNT_KEY] = account;
  }

  String getAccount() {
    if (_commonParamCache.containsKey(_ACCOUNT_KEY)) {
      return _commonParamCache[_ACCOUNT_KEY];
    }
    return null;
  }
}
