import 'package:common_utils/src/text_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_linear_gradient_button/jpat_linear_gradient_button.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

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
  newSizeMid, //按钮高度40px，最小宽度112px，字体大小16px；建议最多4个字符，左右8px；禁止按钮文字折行
  othter, //不满足请用这个
} //大小类别分为大中小

enum MrdButtonType {
  primaryType, //填充背景色色：Red渐变色，文字#FFFFFF；不可用状态为#C8C8C8
  secondaryType, //有边框：字体颜色#FF483D,边框红色；不可用边框颜色：#E6E6E6；字体#C8C8C8
  assistType, // 有边框：字体颜色#646464，边框#C8C8C8；不可用状态默#E6E6E6；字体#C8C8C8
  diyType, //自定义类型返回widget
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
  final String mtaPageName; //埋点的页面名称
  final String mtaKey; //埋点的key
  final Color? leftGradientColor; //渐变背景色
  final Color? rightGradientColor; //渐变背景色
  final double? textSize; //如果大中小不满足，可以自定义大小
  final bool needFollowLargeFont; //是否需要跟谁页面配置的大字体显示 默认是false
  final int maxTitleLength; //title类型最大长度，超过这个长度，按钮为104.w

  /// 阴影颜色 不传不显示
  final Color? shadowColor;

  /// x、y轴阴影大小
  final double offsetX;
  final double offsetY;

  /// 阴影的虚化效果大小
  final double blurRadius;

  const MrdButton({
    super.key,
    required this.onTap,
    required this.mtaPageName,
    this.mtaKey = '',
    this.title = '',
    this.buttonType = MrdButtonType.primaryType,
    this.sizeType = MrdButtonSizeType.sizeBig,
    this.margin = EdgeInsets.zero,
    this.padding,
    this.enable = true,
    this.shadowColor,
    this.diyButton,
    this.leftGradientColor,
    this.rightGradientColor,
    this.needFollowLargeFont = false,
    this.textSize,
    this.blurRadius = 4.0,
    this.offsetX = 1.0,
    this.offsetY = 1.0,
    this.maxTitleLength = 4,
    this.width,
  })  : assert(
          (buttonType == MrdButtonType.diyType && diyButton != null) || (buttonType != MrdButtonType.diyType),
          'buttonType为[MrdButtonType.diyType] diyButton不能为空',
        ),
        assert(
          (buttonType != MrdButtonType.diyType && title.length > 0) || (buttonType == MrdButtonType.diyType),
          'buttonType不为[MrdButtonType.diyType] title必须有值',
        ),
        assert(
          (sizeType == MrdButtonSizeType.othter && textSize != null) || (sizeType != MrdButtonSizeType.othter),
          'sizeType[MrdButtonSizeType.othter] textSize不能为空',
        );

//老页面适配请用这个
  const MrdButton.followLargeFont({
    super.key,
    required this.onTap,
    required this.mtaPageName,
    required this.mtaKey,
    this.title = '',
    this.buttonType = MrdButtonType.primaryType,
    this.sizeType = MrdButtonSizeType.sizeMid,
    this.margin = EdgeInsets.zero,
    this.padding,
    this.enable = true,
    this.diyButton,
    this.leftGradientColor,
    this.rightGradientColor,
    this.textSize,
    this.shadowColor,
    this.width,
    this.blurRadius = 4.0,
    this.offsetX = 1.0,
    this.offsetY = 1.0,
    this.maxTitleLength = 4,
  })  : needFollowLargeFont = true,
        assert(
          (buttonType == MrdButtonType.diyType && diyButton != null) || (buttonType != MrdButtonType.diyType),
          'buttonType为[MrdButtonType.diyType] diyButton不能为空',
        ),
        assert(
          (buttonType != MrdButtonType.diyType && title.length > 0) || (buttonType == MrdButtonType.diyType),
          'buttonType不为[MrdButtonType.diyType] title必须有值',
        ),
        assert(
          (sizeType == MrdButtonSizeType.othter && textSize != null) || (sizeType != MrdButtonSizeType.othter),
          'sizeType[MrdButtonSizeType.othter] textSize不能为空',
        );

  @override
  Widget build(BuildContext context) {
    if (needFollowLargeFont) {
      return _content();
    }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: TextScaleProvider.TEXT_SCALE_STANDARD),
      child: _content(),
    );
  }

  Widget _content() {
    return buttonType == MrdButtonType.primaryType
        ? _primaryButton()
        : buttonType == MrdButtonType.secondaryType
            ? _secondaryTypeButton()
            : buttonType == MrdButtonType.assistType
                ? _assistTypeButton()
                : buttonType == MrdButtonType.diyType
                    ? GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (mtaKey.isNotEmpty) {
                            CommonChannel.track(
                              mtaKey,
                              pageName: mtaPageName,
                            );
                          }
                          onTap();
                        },
                        child: diyButton,
                      )
                    : Container();
  }

//辅助按钮
  Widget _assistTypeButton() {
    return _titleBtn(
      leftGradientColor: Colours.bg_white,
      rightGradientColor: Colours.bg_white,
      textColor: Colours.textBlack1,
      disEnableColor: Colours.bg_white,
      textColorDisEnable: Colours.textBlack3,
      borderWidth: 1,
      borderColor: Colours.bgBlack6,
      disEnableborderColor: Colours.bgBlack6,
      disEnableborderWidth: 1,
    );
  }

//次要按钮
  Widget _secondaryTypeButton() {
    return _titleBtn(
      leftGradientColor: Colours.bg_white,
      rightGradientColor: Colours.bg_white,
      textColor: Colours.textRed1,
      disEnableColor: Colours.bg_white,
      textColorDisEnable: Colours.textBlack5,
      borderWidth: 1,
      borderColor: Colours.bgRed1,
      disEnableborderColor: Colours.bgBlack5,
      disEnableborderWidth: 1,
    );
  }

//主要按钮
  Widget _primaryButton() {
    return _titleBtn(
        leftGradientColor: leftGradientColor ?? Colours.bgRed1,
        rightGradientColor: rightGradientColor ?? Colours.bgRed2,
        textColor: Colours.text_white,
        disEnableColor: Colours.bgBlack5,
        textColorDisEnable: Colours.text_white);
  }

//主要按钮内容
  Widget _titleBtn({
    required Color leftGradientColor,
    required Color rightGradientColor,
    required Color textColor,
    required Color disEnableColor,
    required Color textColorDisEnable,
    Color? disEnableborderColor,
    Color? borderColor,
    double borderWidth = 1,
    double disEnableborderWidth = 1,
  }) {
    double height = 48.w;
    double textSize = this.textSize ?? FontSize.font_sp18;
    double? width;
    double borderRadius = 4.w;
    EdgeInsetsGeometry paddingTemp = padding ?? EdgeInsets.only(left: 8.w, right: 8.w);
    switch (sizeType) {
      case MrdButtonSizeType.sizeBig:
        height = 48.w;
        textSize = FontSize.font_sp18;
        width = this.width ?? (title.length > maxTitleLength ? null : 104.w);
        borderRadius = 4.w;
        break;
      case MrdButtonSizeType.sizeMid:
        height = 40.w;
        textSize = FontSize.font_sp16;
        width = this.width ?? (title.length > maxTitleLength ? null : 96.w);
        borderRadius = 4.w;
        break;
      case MrdButtonSizeType.sizeSmall:
        height = 32.w;
        textSize = FontSize.font_sp15;
        width = this.width ?? (title.length > maxTitleLength ? null : 92.w);
        borderRadius = 4.w;
        break;
      case MrdButtonSizeType.newSizeMid:
        height = 40.w;
        textSize = FontSize.font_sp16;
        width = this.width ?? (title.length > maxTitleLength ? null : 112.w);
        borderRadius = 8.w;
        break;
      case MrdButtonSizeType.othter:
        height = 32.w;
        textSize = this.textSize!;
        width = this.width ?? (title.length > maxTitleLength ? null : 92.w);
        borderRadius = 4.w;
        break;
      default:
    }

    return JpatLinearGradientButton(
      text: title.length == 2 ? TextUtil.formatDigitPatternEnd(title, digit: 1) : title,
      height: height,
      textSize: textSize,
      padding: paddingTemp,
      margin: margin,
      borderRadius: borderRadius,
      borderColor: borderColor,
      borderWidth: borderWidth,
      shadowColor: shadowColor,
      offsetX: offsetX,
      offsetY: offsetY,
      blurRadius: blurRadius,
      leftGradientColor: leftGradientColor,
      rightGradientColor: rightGradientColor,
      textColor: textColor,
      width: width,
      onTap: () {
        if (mtaPageName.isNotEmpty) {
          CommonChannel.track(
            mtaKey.isEmpty ? title : mtaKey,
            pageName: mtaPageName,
          );
        }
        onTap();
      },
      enable: enable,
      disEnableColor: disEnableColor,
      disEnableborderColor: disEnableborderColor,
      disEnableborderWidth: disEnableborderWidth,
      textColorDisEnable: textColorDisEnable,
    );
  }
}
