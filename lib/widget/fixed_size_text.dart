///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/fixed_size_text.dart
/// Description: 固定大小文本组件，不受系统字体大小设置影响
///
part of '../mrd_flutter_framworks.dart';

/// FixedSizeText - 固定大小文本组件
///
/// 扩展自Flutter的Text组件，解决系统字体大小设置对应用内文本的影响问题
/// 通过固定textScaleFactor为1，确保文本大小不会随系统字体大小设置变化
///
/// 核心功能:
/// - 固定文本大小，不受系统字体大小设置影响
/// - 保持Text组件的所有其他功能和属性
///
/// 使用场景:
/// - 需要精确控制文本大小的UI元素
/// - 布局对文本大小敏感的界面
/// - 需要保持设计稿精确还原的场景
class FixedSizeText extends Text {
  /// 构造函数
  ///
  /// 创建一个固定大小的文本组件，默认textScaleFactor为1
  /// 继承Text组件的所有参数，但固定textScaleFactor以确保文本大小不变
  ///
  /// 参数:
  /// - data: 要显示的文本内容
  /// - key: 组件标识符
  /// - style: 文本样式
  /// - strutStyle: 文本支柱样式
  /// - textAlign: 文本对齐方式
  /// - textDirection: 文本方向
  /// - locale: 本地化设置
  /// - softWrap: 是否自动换行
  /// - overflow: 文本溢出处理方式
  /// - textScaleFactor: 文本缩放因子，默认为1，确保不受系统设置影响
  /// - maxLines: 最大行数
  /// - semanticsLabel: 语义标签
  const FixedSizeText(
    super.data, {
    super.key,
    super.style,
    super.strutStyle,
    super.textAlign,
    super.textDirection,
    super.locale,
    super.softWrap,
    super.overflow,
    double super.textScaleFactor = 1,
    super.maxLines,
    super.semanticsLabel,
  });
}
