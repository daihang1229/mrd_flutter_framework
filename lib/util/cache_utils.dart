///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-11 20:03:46
/// FilePath: /mrd_flutter_framworks/lib/util/cache_util.dart
/// Description: 缓存工具类，提供应用内存缓存功能
///
part of '../mrd_flutter_framworks.dart';

/// CacheUtil - 缓存工具类
///
/// 提供应用内存缓存功能，采用单例模式实现
/// 用于存储和获取常用参数，如用户标识、开发模式类型、调试模式等
///
/// 核心功能:
/// - 单例模式实现，确保全局唯一实例
/// - 提供常用参数的存取方法
/// - 支持通用键值对缓存
class CacheUtil {
  /// 工厂构造函数，返回单例实例
  factory CacheUtil() => _getInstance();

  /// 获取单例实例的静态方法
  static CacheUtil get instance => _getInstance();

  /// 单例实例
  static CacheUtil? _instance;

  /// 获取单例实例，如果不存在则创建
  ///
  /// 返回值:
  /// - CacheUtil 单例实例
  static CacheUtil _getInstance() {
    _instance ??= CacheUtil._internal();
    return _instance!;
  }

  /// 用户标识键名
  static const String pinKey = "pin_key";

  /// 真实用户标识键名
  static const String truthPinKey = "truth_pin_key";

  /// A2认证键名
  static const String a2Key = "a2_key";

  /// 账号键名
  static const String accountKey = "account_key";

  /// 开发模式类型键名
  static const String developModeType = "develop_mode_type";

  /// 调试模式键名
  static const String debugMode = "debug_mode";

  /// 个人信息键名
  static const String personInfo = "person_info";

  /// 文件路径键名
  static const String filesPath = "files_path";

  /// 版本名称键名
  static const String versionName = "version_name";

  /// 通用参数缓存Map
  final Map<String, dynamic> _commonParamCache = <String, dynamic>{};

  /// 私有构造函数，防止外部创建实例
  CacheUtil._internal();

  /// 获取用户标识
  ///
  /// 返回值:
  /// - String? 用户标识，不存在时返回null
  String? getPin() {
    if (_commonParamCache.containsKey(pinKey)) {
      return _commonParamCache[pinKey];
    }
    return null;
  }

  /// 获取开发模式类型
  ///
  /// 返回值:
  /// - int? 开发模式类型，不存在时返回null
  int? getDevelopModeType() {
    if (_commonParamCache.containsKey(developModeType)) {
      return _commonParamCache[developModeType];
    }
    return null;
  }

  /// 获取调试模式状态
  ///
  /// 返回值:
  /// - bool? 调试模式状态，不存在时返回null
  bool? getDebugMode() {
    if (_commonParamCache.containsKey(debugMode)) {
      return _commonParamCache[debugMode];
    }
    return null;
  }

  /// 获取A2认证信息
  ///
  /// 返回值:
  /// - String? A2认证信息，不存在时返回null
  String? getA2() {
    if (_commonParamCache.containsKey(a2Key)) {
      return _commonParamCache[a2Key];
    }
    return null;
  }

  /// 存储缓存数据
  ///
  /// 将键值对存入缓存
  ///
  /// 参数:
  /// - key: String 缓存键名
  /// - value: dynamic 缓存值
  void putCache(String key, dynamic value) {
    _commonParamCache[key] = value;
  }

  /// 获取账号信息
  ///
  /// 返回值:
  /// - String? 账号信息，不存在时返回null
  String? getAccount() {
    if (_commonParamCache.containsKey(accountKey)) {
      return _commonParamCache[accountKey];
    }
    return null;
  }

  /// 清空缓存
  ///
  /// 清空所有缓存数据
  void cleanCache() {
    _commonParamCache.clear();
  }

  /// 获取真实用户标识
  ///
  /// 返回值:
  /// - String? 真实用户标识，不存在时返回null
  String? getTruthPin() {
    if (_commonParamCache.containsKey(truthPinKey)) {
      return _commonParamCache[truthPinKey];
    }
    return null;
  }

  /// 获取个人信息
  ///
  /// 返回值:
  /// - Map<dynamic, dynamic>? 个人信息Map，不存在时返回null
  Map<dynamic, dynamic>? getPersoninfo() {
    if (_commonParamCache.containsKey(personInfo)) {
      return _commonParamCache[personInfo];
    }
    return null;
  }

  /// 获取文件路径
  ///
  /// 返回值:
  /// - String 文件路径，不存在时返回空字符串
  String getFilesPath() {
    if (_commonParamCache.containsKey(filesPath)) {
      return _commonParamCache[filesPath];
    }
    return "";
  }

  /// 获取版本名称
  ///
  /// 返回值:
  /// - String 版本名称，不存在时返回空字符串
  String getVersionName() {
    if (_commonParamCache.containsKey(versionName)) {
      return _commonParamCache[versionName];
    }
    return "";
  }
}
