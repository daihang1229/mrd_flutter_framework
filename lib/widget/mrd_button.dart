import 'package:flutter/material.dart';
import 'package:jpat_linear_gradient_button/jpat_linear_gradient_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-24 10:08:06
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_button.dart
/// Description: 新的ui
///
enum MrdButtonSizeType {
  sizeBig, //按钮高度48px，最小宽度104px，字体大小18px；建议最多4个字符，左右最小为8px；禁止按钮文字折行
  sizeMid, //按钮高度40px，最小宽度96px，字体大小16px；建议最多4个字符，左右8px；禁止按钮文字折行
  sizeSmall, //按钮高度32px，最小宽度92px，字体大小15px；建议最多4个字符，左右8px；禁止按钮文字折行
} //大小类别分为大中小

enum MrdButtonType {
  primaryType, //填充背景色色：Red渐变色，文字#FFFFFF；不可用状态为#C8C8C8
  secondaryType, //有边框：字体颜色#FF483D,边框红色；不可用边框颜色：#E6E6E6；字体#C8C8C8
  assistType, // 有边框：字体颜色#646464，边框#C8C8C8；不可用状态默#E6E6E6；字体#C8C8C8
  diyType, //其他类型返回widget
}

class MrdButton extends StatelessWidget {
  final MrdButtonType buttonType; //按钮类型
  final MrdButtonSizeType sizeType; //大小类型
  final String title; //标题
  final EdgeInsetsGeometry margin; //外边距 默认0
  final double? width; // 宽：只有sizeType为other时才起作用
  final GestureTapCallback onTap;
  final bool enable; //是否可点击
  final EdgeInsetsGeometry? padding; //代码里默认成了 EdgeInsets.only(left: 8.w, right: 8.w),
  final Widget? diyButton; //自定义类型

  const MrdButton({
    Key? key,
    this.title = '',
    required this.onTap,
    this.buttonType = MrdButtonType.primaryType,
    this.sizeType = MrdButtonSizeType.sizeBig,
    this.margin = EdgeInsets.zero,
    this.padding,
    this.enable = true,
    this.diyButton,
    this.width,
  })  : assert(
          (buttonType == MrdButtonType.diyType && diyButton != null) || (buttonType != MrdButtonType.diyType),
          'buttonType为[MrdButtonType.diyType] diyButton不能为空',
        ),
        assert(
          (buttonType != MrdButtonType.diyType && title != '') || (buttonType == MrdButtonType.diyType),
          'buttonType不为[MrdButtonType.diyType] title必须有值',
        ),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
      child: buttonType == MrdButtonType.primaryType
          ? _primaryButton()
          : buttonType == MrdButtonType.secondaryType
              ? _secondaryTypeButton()
              : buttonType == MrdButtonType.assistType
                  ? _assistTypeButton()
                  : buttonType == MrdButtonType.assistType
                      ? GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: onTap,
                          child: diyButton,
                        )
                      : Container(),
    );
  }

//辅助按钮
  Widget _assistTypeButton() {
    double height = 48.w;
    double textSize = FontSize.font_sp18;
    double? width;
    EdgeInsetsGeometry paddingTemp = padding ?? EdgeInsets.only(left: 8.w, right: 8.w);
    switch (sizeType) {
      case MrdButtonSizeType.sizeBig:
        height = 48.w;
        textSize = FontSize.font_sp18;
        width = title.length > 4 ? null : 104.w;
        break;
      case MrdButtonSizeType.sizeMid:
        height = 40.w;
        textSize = FontSize.font_sp16;
        width = title.length > 4 ? null : 96.w;
        break;
      case MrdButtonSizeType.sizeSmall:
        height = 32.w;
        textSize = FontSize.font_sp15;
        width = title.length > 4 ? null : 92.w;
        break;
      default:
    }

    return JpatLinearGradientButton(
      text: title,
      height: height,
      textSize: textSize,
      padding: paddingTemp,
      margin: margin,
      borderRadius: 4.w,
      borderWidth: 1,
      borderColor: const Color(0xFFC8C8C8),
      leftGradientColor: Colours.bg_white,
      rightGradientColor: Colours.bg_white,
      textColor: const Color(0xFF646464),
      width: width,
      onTap: onTap,
      enable: enable,
      disEnableColor: Colours.bg_white,
      disEnableborderColor: const Color(0xFFC8C8C8),
      disEnableborderWidth: 1,
      textColorDisEnable: const Color(0xFFC8C8C8),
    );
  }

//次要按钮
  Widget _secondaryTypeButton() {
    double height = 48.w;
    double textSize = FontSize.font_sp18;
    double? width;
    EdgeInsetsGeometry paddingTemp = padding ?? EdgeInsets.only(left: 8.w, right: 8.w);
    switch (sizeType) {
      case MrdButtonSizeType.sizeBig:
        height = 48.w;
        textSize = FontSize.font_sp18;
        width = title.length > 4 ? null : 104.w;
        break;
      case MrdButtonSizeType.sizeMid:
        height = 40.w;
        textSize = FontSize.font_sp16;
        width = title.length > 4 ? null : 96.w;
        break;
      case MrdButtonSizeType.sizeSmall:
        height = 32.w;
        textSize = FontSize.font_sp15;
        width = title.length > 4 ? null : 92.w;
        break;
      default:
    }

    return JpatLinearGradientButton(
      text: title,
      height: height,
      textSize: textSize,
      padding: paddingTemp,
      margin: margin,
      borderRadius: 4.w,
      borderWidth: 1,
      borderColor: const Color(0xFFFF483D),
      leftGradientColor: Colours.bg_white,
      rightGradientColor: Colours.bg_white,
      textColor: const Color(0xFFFF483D),
      width: width,
      onTap: onTap,
      enable: enable,
      disEnableColor: Colours.bg_white,
      disEnableborderColor: const Color(0xFFC8C8C8),
      disEnableborderWidth: 1,
      textColorDisEnable: const Color(0xFFC8C8C8),
    );
  }

//主要按钮
  Widget _primaryButton() {
    double height = 48.w;
    double textSize = FontSize.font_sp18;
    double? width;
    EdgeInsetsGeometry paddingTemp = padding ?? EdgeInsets.only(left: 8.w, right: 8.w);
    switch (sizeType) {
      case MrdButtonSizeType.sizeBig:
        height = 48.w;
        textSize = FontSize.font_sp18;
        width = title.length > 4 ? null : 104.w;
        break;
      case MrdButtonSizeType.sizeMid:
        height = 40.w;
        textSize = FontSize.font_sp16;
        width = title.length > 4 ? null : 96.w;
        break;
      case MrdButtonSizeType.sizeSmall:
        height = 32.w;
        textSize = FontSize.font_sp15;
        width = title.length > 4 ? null : 92.w;
        break;
      default:
    }
    return JpatLinearGradientButton(
      text: title,
      height: height,
      textSize: textSize,
      padding: paddingTemp,
      margin: margin,
      borderRadius: 4.w,
      leftGradientColor: const Color(0xFFFE3327),
      rightGradientColor: const Color(0xFFFF6333),
      textColor: Colors.white,
      width: width,
      onTap: onTap,
      enable: enable,
      disEnableColor: const Color(0xFFC8C8C8),
      textColorDisEnable: Colors.white,
    );
  }
}
