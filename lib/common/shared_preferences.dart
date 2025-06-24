/// Author: zhangwanyu12
/// Date: 6/24/2025
/// Description: 提供对SharedPreferences的封装，实现单例模式的缓存管理类
/// 
/// 示例:
/// ```dart
/// final cache = await SharedPreferencesCache.getInstance();
/// cache.setString('key', 'value');
/// String? value = cache.getString('key');
/// ```

import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferencesCache类提供了对SharedPreferences的封装，实现了单例模式
class SharedPreferencesCache {
  /// 单例实例
  static SharedPreferencesCache? _singleton;

  /// SharedPreferences实例
  static SharedPreferences? _prefs;

  /// 获取SharedPreferencesCache的单例实例
  /// 
  /// 如果实例不存在，则创建一个新的实例并初始化
  /// 返回SharedPreferencesCache的单例实例
  static Future<SharedPreferencesCache> getInstance() async {
    if (_singleton == null) {
      var singleton = SharedPreferencesCache._();
      await singleton._init();
      _singleton = singleton;
    }
    return _singleton!;
  }

  /// 私有构造函数，防止外部直接实例化
  SharedPreferencesCache._();

  /// 初始化SharedPreferences实例
  Future _init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// 检查是否包含指定的键
  /// 
  /// [key] 要检查的键
  /// 返回布尔值，表示是否包含指定的键
  bool containsKey(String key) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
      return false;
    }
    return _prefs!.containsKey(key);
  }

  /// 清除指定键的值
  /// 
  /// [key] 要清除的键
  clear(String key) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
    }
    Future.delayed(const Duration(seconds: 1), () {
      _prefs!.remove(key);
    });
  }

  /// 异步加载SharedPreferencesCache实例
  static loadAsync() async {
    await SharedPreferencesCache.getInstance();
  }

  /// 获取指定键的字符串值
  /// 
  /// [key] 要获取的键
  /// 返回与键关联的字符串值，如果不存在则返回null
  String? getString(String key) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
      return null;
    }
    String? retStr = _prefs!.getString(key);
    return retStr;
  }

  /// 设置指定键的字符串值
  /// 
  /// [key] 要设置的键
  /// [value] 要设置的字符串值
  setString(String key, String value) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
      Future.delayed(const Duration(seconds: 1), () {
        _prefs!.setString(key, value);
      });
      return;
    }
    _prefs!.setString(key, value);
  }

  /// 获取指定键的整数值
  /// 
  /// [key] 要获取的键
  /// 返回与键关联的整数值，如果不存在则返回null
  int? getInt(String key) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
      return null;
    }
    int? retStr = _prefs!.getInt(key);
    return retStr;
  }

  /// 设置指定键的整数值
  /// 
  /// [key] 要设置的键
  /// [value] 要设置的整数值
  setInt(String key, int value) {
    if (_prefs == null) {
      SharedPreferencesCache.loadAsync();
      Future.delayed(const Duration(seconds: 1), () {
        _prefs!.setInt(key, value);
      });
      return;
    }
    _prefs!.setInt(key, value);
  }
}
