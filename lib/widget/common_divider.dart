///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/common_divider.dart
/// Description: 通用分隔线组件，提供标准化的分隔线创建功能
///
part of '../mrd_flutter_framworks.dart';

/// CommonDivider - 通用分隔线工具类
///
/// 提供静态方法用于创建标准化的分隔线，支持:
/// - 自定义高度
/// - 自定义颜色
///
/// 使用场景:
/// - 列表项之间的分隔
/// - 内容区域的分隔
/// - 页面布局的分隔线
class CommonDivider {
  /// 创建标准分隔线
  ///
  /// 生成一个水平分隔线组件，可自定义高度和颜色
  ///
  /// 参数:
  /// - height: 分隔线高度，默认0.5像素
  /// - color: 分隔线颜色，默认浅灰色(0xffD9D9D9)
  ///
  /// 返回值:
  /// - Widget 分隔线组件
  static Widget makeDivider(
      {double height = 0.5, Color color = const Color(0xffD9D9D9)}) {
    return Container(
        height: height,
        decoration: BoxDecoration(shape: BoxShape.rectangle, color: color));
  }
}
