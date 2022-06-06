///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-11 20:03:46
/// FilePath: /mrd_flutter_framworks/lib/util/cache_util.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class CacheUtil {
  factory CacheUtil() => _getInstance();

  static CacheUtil get instance => _getInstance();

  static CacheUtil? _instance;

  static CacheUtil _getInstance() {
    _instance ??= CacheUtil._internal();
    return _instance!;
  }

  static const String pinKey = "pin_key";
  static const String truthPinKey = "truth_pin_key";
  static const String a2Key = "a2_key";
  static const String accountKey = "account_key";
  static const String developModeType = "develop_mode_type";
  static const String debugMode = "debug_mode";
  static const String personInfo = "person_info";
  static const String filesPath = "files_path";
  static const String versionName = "version_name";

  final Map<String, dynamic> _commonParamCache = <String, dynamic>{};

  CacheUtil._internal();

  String? getPin() {
    if (_commonParamCache.containsKey(pinKey)) {
      return _commonParamCache[pinKey];
    }
    return null;
  }

  int? getDevelopModeType() {
    if (_commonParamCache.containsKey(developModeType)) {
      return _commonParamCache[developModeType];
    }
    return null;
  }

  bool? getDebugMode() {
    if (_commonParamCache.containsKey(debugMode)) {
      return _commonParamCache[debugMode];
    }
    return null;
  }

  String? getA2() {
    if (_commonParamCache.containsKey(a2Key)) {
      return _commonParamCache[a2Key];
    }
    return null;
  }

  void putCache(String key, dynamic value) {
    _commonParamCache[key] = value;
  }

  String? getAccount() {
    if (_commonParamCache.containsKey(accountKey)) {
      return _commonParamCache[accountKey];
    }
    return null;
  }

  void cleanCache() {
    _commonParamCache.clear();
  }

  String? getTruthPin() {
    if (_commonParamCache.containsKey(truthPinKey)) {
      return _commonParamCache[truthPinKey];
    }
    return null;
  }

  Map<dynamic, dynamic>? getPersoninfo() {
    if (_commonParamCache.containsKey(personInfo)) {
      return _commonParamCache[personInfo];
    }
    return null;
  }

  String getFilesPath() {
    if (_commonParamCache.containsKey(filesPath)) {
      return _commonParamCache[filesPath];
    }
    return "";
  }

  String getVersionName() {
    if (_commonParamCache.containsKey(versionName)) {
      return _commonParamCache[versionName];
    }
    return "";
  }
}
