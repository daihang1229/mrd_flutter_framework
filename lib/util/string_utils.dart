///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:49:53
/// FilePath: /mrd_flutter_framworks/lib/util/string_utils.dart
/// Description: 字符串工具类，提供字符串处理和验证功能
///
part of '../mrd_flutter_framworks.dart';

/// StringUtils - 字符串工具类
///
/// 提供字符串处理和验证功能，包括空值检查和正则表达式验证
/// 主要用于处理可能为null的字符串值，避免空指针异常，以及验证特定格式的字符串
///
/// 核心功能:
/// - 检查字符串是否为null，为null时返回空字符串
/// - 验证中国大陆手机号码格式
///
/// 使用场景:
/// - 处理网络请求返回的可能为null的字符串
/// - 表单输入验证
/// - 用户输入格式检查
class StringUtils {
  /// 检查字符串是否为null
  ///
  /// 如果传入的字符串为null，则返回空字符串
  /// 否则返回原字符串
  /// 与扩展方法getNotNull配合使用，提供安全的字符串处理
  ///
  /// 参数:
  /// - s: String? 需要检查的字符串
  ///
  /// 返回值:
  /// - String 非null的字符串，如果输入为null则返回空字符串
  ///
  /// 使用示例:
  /// ```dart
  /// String? name;
  /// String safeName = StringUtils.checkStringEmpty(name); // 返回""
  /// ```
  static String checkStringEmpty(String? s) {
    return s.getNotNull;
  }

  /// 验证中国大陆手机号码
  ///
  /// 使用正则表达式验证字符串是否符合中国大陆手机号码格式
  /// 支持+86和00开头的国际格式
  ///
  /// 参数:
  /// - str: String 需要验证的字符串
  ///
  /// 返回值:
  /// - bool 是否符合中国大陆手机号码格式
  ///
  /// 使用示例:
  /// ```dart
  /// bool isValid = StringUtils.isChinaPhoneLegal("13812345678"); // 返回true
  /// bool isValid2 = StringUtils.isChinaPhoneLegal("+8613812345678"); // 返回true
  /// bool isValid3 = StringUtils.isChinaPhoneLegal("1381234"); // 返回false
  /// ```
  static bool isChinaPhoneLegal(String str) {
    return RegExp('^(?:(?:\\+|00)86)?1\\d{10}\$').hasMatch(str);
  }
}
