import 'package:common_utils/src/text_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/widget/jpat_linear_gradient_button.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-24 10:08:06
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_button.dart
/// Description: 统一按钮组件，提供多种样式和尺寸的按钮实现
///
/// 按钮尺寸类型枚举
///
/// 定义按钮的不同尺寸规格，包括高度、宽度和字体大小
enum MrdButtonSizeType {
  /// 大尺寸按钮
  ///
  /// 按钮高度48px，最小宽度104px，字体大小18px
  /// 建议最多4个字符，左右内边距最小为8px
  /// 禁止按钮文字折行
  sizeBig,

  /// 中尺寸按钮
  ///
  /// 按钮高度40px，最小宽度96px，字体大小16px
  /// 建议最多4个字符，左右内边距8px
  /// 禁止按钮文字折行
  sizeMid,

  /// 小尺寸按钮
  ///
  /// 按钮高度32px，最小宽度92px，字体大小15px
  /// 建议最多4个字符，左右内边距8px
  /// 禁止按钮文字折行
  sizeSmall,

  /// 新版中尺寸按钮
  ///
  /// 按钮高度40px，最小宽度112px，字体大小16px
  /// 建议最多4个字符，左右内边距8px
  /// 禁止按钮文字折行
  /// 与sizeMid的区别是圆角更大(8px)，最小宽度更宽
  newSizeMid,

  /// 自定义尺寸
  ///
  /// 当预设尺寸不满足需求时使用
  /// 需要手动指定textSize参数
  othter,
}

/// 按钮类型枚举
///
/// 定义按钮的不同样式类型，包括背景色、边框和文字颜色
enum MrdButtonType {
  /// 主要按钮类型
  ///
  /// 填充背景色：Red渐变色
  /// 文字颜色：#FFFFFF
  /// 不可用状态背景色：#C8C8C8
  primaryType,

  /// 次要按钮类型
  ///
  /// 有边框：字体颜色#FF483D，边框红色
  /// 不可用状态：边框颜色#E6E6E6，字体颜色#C8C8C8
  secondaryType,

  /// 辅助按钮类型
  ///
  /// 有边框：字体颜色#646464，边框#C8C8C8
  /// 不可用状态：边框颜色#E6E6E6，字体颜色#C8C8C8
  assistType,

  /// 自定义按钮类型
  ///
  /// 完全自定义按钮样式，需要提供diyButton参数
  diyType,
}

/// MrdButton - 统一按钮组件
///
/// 提供多种样式和尺寸的按钮实现，支持:
/// - 多种预设尺寸和样式
/// - 自定义尺寸和样式
/// - 渐变背景色
/// - 边框样式
/// - 阴影效果
/// - 禁用状态
/// - 埋点统计
///
/// 使用场景:
/// - 页面中需要统一样式的按钮
/// - 需要不同尺寸和样式的按钮
/// - 需要带埋点统计的按钮
class MrdButton extends StatelessWidget {
  /// 按钮类型
  ///
  /// 决定按钮的样式，包括背景色、边框和文字颜色
  final MrdButtonType buttonType;

  /// 按钮尺寸类型
  ///
  /// 决定按钮的尺寸，包括高度、宽度和字体大小
  final MrdButtonSizeType sizeType;

  /// 按钮标题文本
  final String title;

  /// 按钮外边距
  ///
  /// 默认为EdgeInsets.zero
  final EdgeInsetsGeometry margin;

  /// 按钮宽度
  ///
  /// 只有sizeType为othter时才起作用
  /// 如果不指定，则根据title长度自动计算
  final double? width;

  /// 按钮点击回调函数
  final GestureTapCallback onTap;

  /// 按钮是否可点击
  ///
  /// 默认为true
  final bool enable;

  /// 按钮内边距
  ///
  /// 默认为EdgeInsets.only(left: 8.w, right: 8.w)
  final EdgeInsetsGeometry? padding;

  /// 自定义按钮组件
  ///
  /// 当buttonType为diyType时必须提供
  final Widget? diyButton;

  /// 埋点的页面名称
  final String mtaPageName;

  /// 埋点的key
  ///
  /// 默认为空字符串，如果为空则使用title作为key
  final String mtaKey;

  /// 渐变背景色左侧颜色
  ///
  /// 主要用于primaryType类型按钮
  final Color? leftGradientColor;

  /// 渐变背景色右侧颜色
  ///
  /// 主要用于primaryType类型按钮
  final Color? rightGradientColor;

  /// 自定义文字大小
  ///
  /// 如果预设尺寸不满足需求，可以自定义文字大小
  /// 当sizeType为othter时必须提供
  final double? textSize;

  /// 是否需要跟随页面配置的大字体显示
  ///
  /// 默认为false
  final bool needFollowLargeFont;

  /// 标题最大长度
  ///
  /// 超过这个长度，按钮宽度将自适应而不是使用最小宽度
  /// 默认为4
  final int maxTitleLength;

  /// 阴影颜色
  ///
  /// 不传则不显示阴影
  final Color? shadowColor;

  /// X轴阴影偏移量
  ///
  /// 默认为1.0
  final double offsetX;

  /// Y轴阴影偏移量
  ///
  /// 默认为1.0
  final double offsetY;

  /// 阴影的虚化效果大小
  ///
  /// 值越大阴影越模糊，默认为4.0
  final double blurRadius;

  /// 标准按钮构造函数
  ///
  /// 创建一个标准的按钮组件，可以自定义样式、尺寸和行为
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
          (buttonType == MrdButtonType.diyType && diyButton != null) ||
              (buttonType != MrdButtonType.diyType),
          'buttonType为[MrdButtonType.diyType] diyButton不能为空',
        ),
        assert(
          (buttonType != MrdButtonType.diyType && title.length > 0) ||
              (buttonType == MrdButtonType.diyType),
          'buttonType不为[MrdButtonType.diyType] title必须有值',
        ),
        assert(
          (sizeType == MrdButtonSizeType.othter && textSize != null) ||
              (sizeType != MrdButtonSizeType.othter),
          'sizeType[MrdButtonSizeType.othter] textSize不能为空',
        );

  /// 跟随大字体的按钮构造函数
  ///
  /// 创建一个会跟随系统大字体设置的按钮组件
  /// 主要用于老页面的适配，使按钮文字大小能够跟随系统字体大小设置变化
  ///
  /// 与标准构造函数的区别:
  /// - needFollowLargeFont 固定为 true
  /// - 默认尺寸为 MrdButtonSizeType.sizeMid
  /// - mtaKey 为必填参数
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
          (buttonType == MrdButtonType.diyType && diyButton != null) ||
              (buttonType != MrdButtonType.diyType),
          'buttonType为[MrdButtonType.diyType] diyButton不能为空',
        ),
        assert(
          (buttonType != MrdButtonType.diyType && title.length > 0) ||
              (buttonType == MrdButtonType.diyType),
          'buttonType不为[MrdButtonType.diyType] title必须有值',
        ),
        assert(
          (sizeType == MrdButtonSizeType.othter && textSize != null) ||
              (sizeType != MrdButtonSizeType.othter),
          'sizeType[MrdButtonSizeType.othter] textSize不能为空',
        );

  /// 构建按钮组件
  ///
  /// 根据needFollowLargeFont属性决定是否跟随系统字体大小设置
  /// 如果needFollowLargeFont为true，则直接返回_content()
  /// 否则使用MediaQuery设置固定的textScaleFactor，确保按钮文字大小不受系统设置影响
  @override
  Widget build(BuildContext context) {
    if (needFollowLargeFont) {
      return _content();
    }
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaleFactor: TextScaleProvider.TEXT_SCALE_STANDARD),
      child: _content(),
    );
  }

  /// 根据按钮类型生成对应的按钮内容
  ///
  /// 根据buttonType属性选择不同的按钮实现:
  /// - primaryType: 调用_primaryButton()生成主要按钮
  /// - secondaryType: 调用_secondaryTypeButton()生成次要按钮
  /// - assistType: 调用_assistTypeButton()生成辅助按钮
  /// - diyType: 使用提供的diyButton自定义按钮
  ///
  /// 对于diyType类型，会包装一个GestureDetector来处理点击事件和埋点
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
                          onTap();
                          if (mtaKey.isNotEmpty) {
                            CommonChannel.track(
                              mtaKey,
                              pageName: mtaPageName,
                            );
                          }
                        },
                        child: diyButton,
                      )
                    : Container();
  }

  /// 创建辅助按钮
  ///
  /// 辅助按钮样式:
  /// - 白色背景
  /// - 黑色文字(textBlack1)
  /// - 灰色边框(bgBlack6)
  /// - 禁用状态: 白色背景，浅灰色文字(textBlack3)，灰色边框(bgBlack6)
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

  /// 创建次要按钮
  ///
  /// 次要按钮样式:
  /// - 白色背景
  /// - 红色文字(textRed1)
  /// - 红色边框(bgRed1)
  /// - 禁用状态: 白色背景，浅灰色文字(textBlack5)，灰色边框(bgBlack5)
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

  /// 创建主要按钮
  ///
  /// 主要按钮样式:
  /// - 红色渐变背景(bgRed1 -> bgRed2)，可通过leftGradientColor和rightGradientColor自定义
  /// - 白色文字(text_white)
  /// - 无边框
  /// - 禁用状态: 灰色背景(bgBlack5)，白色文字(text_white)
  Widget _primaryButton() {
    return _titleBtn(
        leftGradientColor: leftGradientColor ?? Colours.bgRed1,
        rightGradientColor: rightGradientColor ?? Colours.bgRed2,
        textColor: Colours.text_white,
        disEnableColor: Colours.bgBlack5,
        textColorDisEnable: Colours.text_white);
  }

  /// 创建按钮的核心实现
  ///
  /// 根据按钮类型和尺寸配置，创建具有特定样式的按钮
  /// 使用JpatLinearGradientButton实现渐变背景、边框、文字样式等效果
  ///
  /// 参数:
  /// - leftGradientColor: 渐变背景左侧颜色
  /// - rightGradientColor: 渐变背景右侧颜色
  /// - textColor: 文字颜色
  /// - disEnableColor: 禁用状态背景颜色
  /// - textColorDisEnable: 禁用状态文字颜色
  /// - disEnableborderColor: 禁用状态边框颜色
  /// - borderColor: 边框颜色
  /// - borderWidth: 边框宽度，默认为1
  /// - disEnableborderWidth: 禁用状态边框宽度，默认为1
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
    EdgeInsetsGeometry paddingTemp =
        padding ?? EdgeInsets.only(left: 8.w, right: 8.w);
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
      text: title.length == 2
          ? TextUtil.formatDigitPatternEnd(title, digit: 1)
          : title,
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
        onTap();
        if (mtaPageName.isNotEmpty) {
          CommonChannel.track(
            mtaKey.isEmpty ? title : mtaKey,
            pageName: mtaPageName,
          );
        }
      },
      enable: enable,
      disEnableColor: disEnableColor,
      disEnableborderColor: disEnableborderColor,
      disEnableborderWidth: disEnableborderWidth,
      textColorDisEnable: textColorDisEnable,
    );
  }
}
