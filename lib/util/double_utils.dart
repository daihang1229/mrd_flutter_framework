///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/double_utils.dart
/// Description: 浮点数工具类，提供浮点数类型检查和处理功能
///
part of '../mrd_flutter_framworks.dart';

/// DoubleUtils - 浮点数工具类
///
/// 提供浮点数类型的检查和处理功能，确保浮点数值的安全使用
/// 主要用于处理可能为null的浮点数值，避免空指针异常
///
/// 核心功能:
/// - 检查浮点数是否为null，为null时返回默认值0.0
/// - 与扩展方法getNotNull配合使用，提供安全的浮点数处理
class DoubleUtils {
  /// 检查浮点数是否为null
  ///
  /// 如果传入的浮点数为null，则返回默认值0.0
  /// 否则返回原值
  ///
  /// 参数:
  /// - num: double? 需要检查的浮点数
  ///
  /// 返回值:
  /// - double 非null的浮点数值
  ///
  /// 使用示例:
  /// ```dart
  /// double? value;
  /// double safeValue = DoubleUtils.checkDoubleEmpty(value); // 返回0.0
  /// ```
  static double checkDoubleEmpty(double? num) {
    return num.getNotNull;
  }
}
