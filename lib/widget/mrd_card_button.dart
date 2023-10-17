import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import 'mrd_button.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-25 14:51:02
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_card_button.dart
/// Description: 卡片类型的按钮
///

enum MrdCardButtonType {
  primaryType, //主要按钮的红色
  primaryOrangeType, //主要按钮的橙色
  secondaryType, //有边框：字体颜色#FF483D
  assistType, //辅助按钮类别

}

class MrdCardButton extends StatelessWidget {
  final MrdCardButtonType cardButtonType;
  final GestureTapCallback onTap;
  final bool enable; //是否可点击
  final String mtaPageName; //埋点的页面名称
  final String mtaKey; //埋点的key
  final String title; //标题
  final MrdButtonSizeType sizeType; //大小类型
  final bool needFollowLargeFont; //是否需要跟谁页面配置的大字体显示 默认是false
  final EdgeInsetsGeometry margin; //外边距 默认0
  const MrdCardButton({
    Key? key,
    this.cardButtonType = MrdCardButtonType.primaryType,
    required this.onTap,
    required this.mtaPageName,
    required this.mtaKey,
    required this.title,
    this.enable = true,
    this.margin = EdgeInsets.zero,
    this.needFollowLargeFont = false,
    this.sizeType = MrdButtonSizeType.sizeMid,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (needFollowLargeFont) {
      return _content(context);
    }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: TextScaleProvider.TEXT_SCALE_STANDARD),
      child: _content(context),
    );
  }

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
      leftGradientColor: cardButtonType == MrdCardButtonType.primaryOrangeType ? const Color(0xFFFF8727) : null,
      rightGradientColor: cardButtonType == MrdCardButtonType.primaryOrangeType ? const Color(0xFFFFA533) : null,
      mtaPageName: mtaPageName,
      mtaKey: mtaKey,
    );
  }
}
