part of jd.mrd_flutter_frameworks;

/// StringUtils - 字符串处理工具类
///
/// 提供字符串的安全处理和验证功能，包括空值检查和手机号验证。
/// 主要用于防止空指针异常和进行常见的字符串验证操作。
///
/// 核心功能：
/// - 字符串空值安全处理
/// - 中国大陆手机号格式验证
///
/// 使用示例：
/// ```dart
/// // 空值安全处理
/// String? nullableString;
/// String safeString = StringUtils.checkStringEmpty(nullableString); // 返回空字符串而不是null
///
/// // 手机号验证
/// bool isValid = StringUtils.isChinaPhoneLegal('13812345678'); // 返回true
/// ```
class StringUtils {
  /// 检查字符串是否为null，为null返回空字符串
  ///
  /// 使用扩展方法getNotNull处理可能为null的字符串，防止空指针异常
  ///
  /// 参数:
  /// - s: String? 需要检查的字符串，可能为null
  ///
  /// 返回值:
  /// - String 非空的字符串，如果输入为null则返回空字符串
  static String checkStringEmpty(String? s) {
    return s.getNotNull;
  }

  /// 验证中国大陆手机号码格式
  ///
  /// 使用正则表达式验证手机号是否符合中国大陆手机号格式
  /// 支持可选的国家代码(+86或0086)，后跟11位数字，第一位必须是1
  ///
  /// 参数:
  /// - str: String 需要验证的手机号字符串
  ///
  /// 返回值:
  /// - bool 是否符合中国大陆手机号格式
  static bool isChinaPhoneLegal(String str) {
    return RegExp('^(?:(?:\\+|00)86)?1\\d{10}\$').hasMatch(str);
  }
}
