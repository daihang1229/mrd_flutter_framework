///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-24 21:24:47
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_bottom_button.dart
/// Description: 底部按钮组件，提供多种布局和样式的底部按钮实现
///
library;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import 'mrd_button.dart';

/// 底部按钮布局类型枚举
///
/// 定义底部按钮的不同布局方式，包括按钮数量和图片位置
enum MrdBottomButtonType {
  /// 单按钮布局
  ///
  /// 底部只有一个按钮，宽度为345.w
  oneButton,

  /// 双按钮布局
  ///
  /// 底部有两个并排的按钮，每个按钮宽度为168.w
  twoButton,

  /// 一图一按钮布局
  ///
  /// 左边一个图片，右边一个按钮
  /// 按钮宽度为284.w
  oneImageAndButton,

  /// 两图一按钮布局
  ///
  /// 左边两个图片，右边一个按钮
  /// 按钮宽度为223.w
  twoImageAndButton,

  /// 两图两按钮布局
  ///
  /// 左边两个图片，右边两个按钮
  /// 每个按钮宽度为107.w
  twoImageAndTwoButton,
}

/// MrdBottomButton - 底部按钮组件
///
/// 提供多种布局和样式的底部按钮实现，支持:
/// - 多种预设布局方式
/// - 单按钮和多按钮布局
/// - 按钮和图片混合布局
/// - 吸底固定和普通布局
/// - 自定义按钮样式
///
/// 使用场景:
/// - 页面底部的操作按钮
/// - 需要固定在屏幕底部的按钮组
/// - 需要多个按钮并排显示的场景
class MrdBottomButton extends StatelessWidget {
  /// 底部按钮布局类型
  ///
  /// 决定底部按钮的布局方式，包括按钮数量和图片位置
  final MrdBottomButtonType buttonType;

  /// 按钮列表
  ///
  /// 包含所有需要显示的按钮模型
  final List<MrdBottomButtonModel> buttonList;

  /// 是否吸底固定
  ///
  /// true: 固定在屏幕底部
  /// false: 随内容滚动
  /// 默认为true
  final bool isAbsorbBottom;

  /// 是否需要跟随页面配置的大字体显示
  ///
  /// true: 跟随系统字体大小设置
  /// false: 使用固定字体大小
  /// 默认为false
  final bool needFollowLargeFont;

  /// 页面上下文
  ///
  /// 用于获取底部安全区域高度
  /// 如果为null，则使用comNavigatorKey.currentContext
  final BuildContext? pageContext;

  const MrdBottomButton({
    super.key,
    this.buttonType = MrdBottomButtonType.oneButton,
    this.needFollowLargeFont = false,
    this.isAbsorbBottom = true,
    this.pageContext,
    required this.buttonList,
  }) : assert(
          (buttonList.length > 0),
          'buttonList不能为空',
        );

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

  /// 创建底部按钮内容
  ///
  /// 根据buttonType属性和buttonList创建对应的按钮布局
  /// 处理不同布局类型的按钮宽度计算和排列方式
  /// 根据isAbsorbBottom属性决定是否固定在屏幕底部
  Widget _content(BuildContext context) {
    List<MrdButton> children = [];
    for (var i = 0; i < buttonList.length; i++) {
      MrdBottomButtonModel model = buttonList[i];
      if (model.diyButton != null) {
        children.add(MrdButton(
          onTap: model.onTap,
          mtaPageName: model.mtaPageName,
          mtaKey: model.mtaKey,
          buttonType: model.buttonType,
          enable: model.enable,
          needFollowLargeFont: needFollowLargeFont,
          diyButton: model.diyButton,
        ));
      } else {
        double width = 345.w;
        if (buttonType == MrdBottomButtonType.oneButton) {
          width = 345.w;
        } else if (buttonType == MrdBottomButtonType.twoButton) {
          width = 168.w;
        } else if (buttonType == MrdBottomButtonType.oneImageAndButton) {
          width = 284.w;
        } else if (buttonType == MrdBottomButtonType.twoImageAndButton) {
          width = 223.w;
        } else if (buttonType == MrdBottomButtonType.twoImageAndTwoButton) {
          width = 107.w;
        }
        children.add(MrdButton(
          onTap: model.onTap,
          mtaPageName: model.mtaPageName,
          mtaKey: model.mtaKey,
          title: model.title,
          needFollowLargeFont: needFollowLargeFont,
          width: width,
          enable: model.enable,
          sizeType: model.sizeType,
          buttonType: model.buttonType,
        ));
      }
    }
    if (isAbsorbBottom) {
      return Container(
        width: MediaQuery.of(context).size.width,
        color: Colours.bg_white,
        // color: Color.fromRGBO(Random().nextInt(256), Random().nextInt(256), Random().nextInt(256), 1),
        alignment: Alignment.center,
        height: 64.w + getBottomPadding(pageContext),
        child: SafeArea(
            child: Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.only(
            left: 15.w,
            right: 15.w,
            top: 8.w,
            // bottom: 8.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: children,
          ),
        )),
      );
    }

    return Container(
      color: Colours.bg_white,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: children,
      ),
    );
  }
}

double getBottomPadding(BuildContext? pageContext) {
  final context = pageContext ?? comNavigatorKey.currentContext;
  if (context == null) {
    return 0.0;
  }
  return MediaQuery.of(context).padding.bottom;
}

/// MrdBottomButtonModel - 底部按钮模型
///
/// 定义底部按钮的属性和行为，用于创建MrdBottomButton中的按钮
///
/// 使用场景:
/// - 定义底部按钮的标题、样式和点击行为
/// - 配置按钮的埋点信息
/// - 自定义按钮的外观和行为
class MrdBottomButtonModel {
  /// 按钮标题文本
  final String title;

  /// 按钮点击回调函数
  final GestureTapCallback onTap;

  /// 自定义按钮组件
  ///
  /// 当需要完全自定义按钮外观时使用
  final Widget? diyButton;

  /// 埋点的页面名称
  final String mtaPageName;

  /// 按钮类型
  ///
  /// 决定按钮的样式，包括背景色、边框和文字颜色
  final MrdButtonType buttonType;

  /// 埋点的key
  final String mtaKey;

  /// 按钮尺寸类型
  ///
  /// 决定按钮的尺寸，包括高度、宽度和字体大小
  final MrdButtonSizeType sizeType;

  /// 按钮是否可点击
  ///
  /// 默认为true
  final bool enable;

  /// 底部按钮模型构造函数
  ///
  /// 创建一个底部按钮模型，用于MrdBottomButton中的按钮创建
  MrdBottomButtonModel({
    this.title = '',
    required this.onTap,
    required this.mtaPageName,
    required this.mtaKey,
    this.sizeType = MrdButtonSizeType.sizeBig,
    this.buttonType = MrdButtonType.primaryType,
    this.enable = true,
    this.diyButton,
  });
}
