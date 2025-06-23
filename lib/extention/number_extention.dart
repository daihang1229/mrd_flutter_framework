///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/extention/number_extention.dart
/// Description: 数字和字符串的空安全扩展工具
///
/// 为可空的基本类型提供空安全的扩展方法，简化空值处理
/// 包括int、double和String类型的空安全处理和类型转换
///

/// IntExtension - 整数扩展
///
/// 为可空整数类型提供空安全的扩展方法
///
/// 核心功能:
/// - 空安全的值获取
/// - 时间戳转换为DateTime
extension IntExtension on int? {
  /// 获取安全的整数值
  ///
  /// 如果当前值为null，则返回默认值
  ///
  /// 参数:
  /// - defaultValue: int 默认值，默认为0
  ///
  /// 返回值:
  /// - int 非空的整数值
  int safe({int defaultValue = 0}) {
    return this ?? defaultValue;
  }

  /// 将时间戳转换为DateTime对象
  ///
  /// 将毫秒时间戳转换为DateTime对象
  /// 如果当前值为null，则返回null
  ///
  /// 返回值:
  /// - DateTime? 转换后的日期时间对象，可能为null
  DateTime? dateTime() {
    if (this != null) {
      return DateTime.fromMillisecondsSinceEpoch(this!);
    }
    return null;
  }
}

/// DoubleExtension - 浮点数扩展
///
/// 为可空浮点数类型提供空安全的扩展方法
///
/// 核心功能:
/// - 空安全的值获取
extension DoubleExtension on double? {
  /// 获取安全的浮点数值
  ///
  /// 如果当前值为null，则返回默认值
  ///
  /// 参数:
  /// - defaultVale: double 默认值，默认为0.0
  ///
  /// 返回值:
  /// - double 非空的浮点数值
  double safe({double defaultVale = 0.0}) {
    return this ?? defaultVale;
  }
}

/// StringExtension - 字符串扩展
///
/// 为可空字符串类型提供空安全的扩展方法
///
/// 核心功能:
/// - 空安全的值获取
extension StringExtension on String? {
  /// 获取安全的字符串值
  ///
  /// 如果当前值为null，则返回默认值
  ///
  /// 参数:
  /// - defaultVale: String 默认值，默认为空字符串
  ///
  /// 返回值:
  /// - String 非空的字符串值
  String safe({String defaultVale = ''}) {
    return this ?? defaultVale;
  }
}
