///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/int_utils.dart
/// Description: 整数工具类，提供整数类型检查和处理功能
///
part of '../mrd_flutter_framworks.dart';

/// IntUtils - 整数工具类
///
/// 提供整数类型的检查和处理功能，确保整数值的安全使用
/// 主要用于处理可能为null的整数值，避免空指针异常
///
/// 核心功能:
/// - 检查整数是否为null，为null时返回默认值0
/// - 与扩展方法getNotNull配合使用，提供安全的整数处理
///
/// 使用场景:
/// - 处理网络请求返回的可能为null的整数值
/// - 处理用户输入的可能为null的整数值
/// - 确保计算过程中不会因为null值导致异常
class IntUtils {
  /// 检查整数是否为null
  ///
  /// 如果传入的整数为null，则返回默认值0
  /// 否则返回原值
  ///
  /// 参数:
  /// - num: int? 需要检查的整数
  ///
  /// 返回值:
  /// - int 非null的整数值
  ///
  /// 使用示例:
  /// ```dart
  /// int? value;
  /// int safeValue = IntUtils.checkIntEmpty(value); // 返回0
  /// ```
  static int checkIntEmpty(int? num) {
    return num.getNotNull;
  }
}
