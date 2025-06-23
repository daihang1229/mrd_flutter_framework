import 'package:flutter/material.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2020-03-23 17:39:01
/// FilePath: /mrd_flutter_framworks/lib/extention/individual_driver_color.dart
/// Description: 颜色扩展工具
///
/// 为Color类提供京东物流司机端特定的颜色处理方法
/// 用于统一应用的颜色风格和主题
///
/// 使用场景:
/// - 主题色处理
/// - 品牌色应用
/// - 颜色风格统一
///
/// 示例:
/// ```dart
/// Color darkColor = Colors.red.individual_driver_dark(20);
/// ```
extension individual_driver on Color {
  /// 获取京东物流司机端暗色主题色
  ///
  /// 返回京东物流司机端标准红色，忽略传入的darkvalue参数
  /// 用于统一应用的主题色
  ///
  /// 参数:
  /// - darkvalue: int 暗色值（当前实现中未使用）
  ///
  /// 返回值:
  /// - Color 京东物流司机端标准红色 (0xffFF483D)
  Color individual_driver_dark(int darkvalue) {
    return const Color(0xffFF483D);
  }
}
