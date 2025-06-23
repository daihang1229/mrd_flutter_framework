import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import 'mrd_button.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-25 14:51:02
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_card_button.dart
/// Description: 卡片类型的按钮
///

/// 卡片按钮类型枚举
///
/// 定义卡片按钮的不同样式类型，包括背景色、边框和文字颜色
enum MrdCardButtonType {
  /// 主要按钮类型 - 红色
  ///
  /// 使用红色渐变背景色
  /// 文字颜色为白色
  primaryType,

  /// 主要按钮类型 - 橙色
  ///
  /// 使用橙色渐变背景色(#FF8727 -> #FFA533)
  /// 文字颜色为白色
  primaryOrangeType,

  /// 次要按钮类型
  ///
  /// 有边框，字体颜色为#FF483D
  /// 与MrdButtonType.secondaryType对应
  secondaryType,

  /// 辅助按钮类型
  ///
  /// 与MrdButtonType.assistType对应
  /// 有边框，字体颜色为#646464，边框为#C8C8C8
  assistType,
}

/// MrdCardButton - 卡片按钮组件
///
/// 提供卡片样式的按钮实现，基于MrdButton封装，支持:
/// - 多种预设样式(红色、橙色、边框样式)
/// - 自定义尺寸和外边距
/// - 埋点统计
///
/// 使用场景:
/// - 需要卡片样式按钮的场景
/// - 需要特定颜色(红色或橙色)按钮的场景
/// - 需要统一样式的卡片按钮
class MrdCardButton extends StatelessWidget {
  /// 卡片按钮类型
  ///
  /// 决定按钮的样式，包括背景色、边框和文字颜色
  final MrdCardButtonType cardButtonType;

  /// 按钮点击回调函数
  final GestureTapCallback onTap;

  /// 按钮是否可点击
  ///
  /// 默认为true
  final bool enable;

  /// 埋点的页面名称
  final String mtaPageName;

  /// 埋点的key
  final String mtaKey;

  /// 按钮标题文本
  final String title;

  /// 按钮尺寸类型
  ///
  /// 决定按钮的尺寸，包括高度、宽度和字体大小
  /// 默认为MrdButtonSizeType.sizeMid
  final MrdButtonSizeType sizeType;

  /// 是否需要跟随页面配置的大字体显示
  ///
  /// true: 跟随系统字体大小设置
  /// false: 使用固定字体大小
  /// 默认为false
  final bool needFollowLargeFont;

  /// 按钮外边距
  ///
  /// 默认为EdgeInsets.zero
  final EdgeInsetsGeometry margin;

  /// 卡片按钮构造函数
  ///
  /// 创建一个卡片样式的按钮组件，可以自定义样式、尺寸和行为
  ///
  /// 参数:
  /// - cardButtonType: 卡片按钮类型，默认为MrdCardButtonType.primaryType
  /// - onTap: 按钮点击回调函数
  /// - mtaPageName: 埋点的页面名称
  /// - mtaKey: 埋点的key
  /// - title: 按钮标题文本
  /// - enable: 按钮是否可点击，默认为true
  /// - margin: 按钮外边距，默认为EdgeInsets.zero
  /// - needFollowLargeFont: 是否需要跟随页面配置的大字体显示，默认为false
  /// - sizeType: 按钮尺寸类型，默认为MrdButtonSizeType.sizeMid
  const MrdCardButton({
    super.key,
    this.cardButtonType = MrdCardButtonType.primaryType,
    required this.onTap,
    required this.mtaPageName,
    required this.mtaKey,
    required this.title,
    this.enable = true,
    this.margin = EdgeInsets.zero,
    this.needFollowLargeFont = false,
    this.sizeType = MrdButtonSizeType.sizeMid,
  });

  /// 构建卡片按钮组件
  ///
  /// 根据needFollowLargeFont属性决定是否跟随系统字体大小设置
  /// 如果needFollowLargeFont为true，则直接返回_content()
  /// 否则使用MediaQuery设置固定的textScaleFactor，确保按钮文字大小不受系统设置影响
  @override
  Widget build(BuildContext context) {
    if (needFollowLargeFont) {
      return _content(context);
    }
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaleFactor: TextScaleProvider.TEXT_SCALE_STANDARD),
      child: _content(context),
    );
  }

  /// 创建卡片按钮内容
  ///
  /// 根据cardButtonType属性创建对应的MrdButton
  /// 处理不同类型按钮的样式映射和颜色设置:
  /// - assistType 映射到 MrdButtonType.assistType
  /// - secondaryType 映射到 MrdButtonType.secondaryType
  /// - 其他类型映射到 MrdButtonType.primaryType
  /// - primaryOrangeType 使用橙色渐变背景色(#FF8727 -> #FFA533)
  Widget _content(BuildContext context) {
    return MrdButton(
      sizeType: sizeType,
      enable: enable,
      onTap: onTap,
      title: title,
      margin: margin,
      needFollowLargeFont: needFollowLargeFont,
      buttonType: cardButtonType == MrdCardButtonType.assistType
          ? MrdButtonType.assistType
          : cardButtonType == MrdCardButtonType.secondaryType
              ? MrdButtonType.secondaryType
              : MrdButtonType.primaryType,
      leftGradientColor: cardButtonType == MrdCardButtonType.primaryOrangeType
          ? const Color(0xFFFF8727)
          : null,
      rightGradientColor: cardButtonType == MrdCardButtonType.primaryOrangeType
          ? const Color(0xFFFFA533)
          : null,
      mtaPageName: mtaPageName,
      mtaKey: mtaKey,
    );
  }
}
