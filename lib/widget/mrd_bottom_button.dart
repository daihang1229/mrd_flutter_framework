///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-24 21:24:47
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_bottom_button.dart
/// Description:
///
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'mrd_button.dart';

enum MrdBottomButtonType {
  oneButton, //只有一个按钮的
  twoButton, //有两个按钮的
  oneImageAndButton, //左边一个图片右边一个按钮的
  twoImageAndButton, //左边两个图片右边一个按钮的
  twoImageAndTwoButton, //左边两个图片右边两个按钮的
} //大小类别分为大中小

///
/// Author: liyanjun43
/// description: 底部按钮的样式
///
class MrdBottomButton extends StatelessWidget {
  final MrdBottomButtonType buttonType;
  final List<MrdBottomButtonModel> buttonList;
  final bool isAbsorbBottom; //是否吸底
  final bool needFollowLargeFont; //是否需要跟谁页面配置的大字体显示 默认是false
  final BuildContext? pageContext;
  const MrdBottomButton({
    Key? key,
    this.buttonType = MrdBottomButtonType.oneButton,
    this.needFollowLargeFont = false,
    this.isAbsorbBottom = false,
    this.pageContext,
    required this.buttonList,
  })  : assert(
          (buttonList.length > 0),
          'buttonList不能为空',
        ),
        super(key: key);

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
        height: 64.w + MediaQuery.of(pageContext ?? comNavigatorKey.currentContext!).padding.bottom,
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

class MrdBottomButtonModel {
  final String title; //点击头
  final GestureTapCallback onTap; //点击事件
  final Widget? diyButton; //图片的
  final String mtaPageName; //埋点的页面名称
  final MrdButtonType buttonType; //按钮类别
  final String mtaKey; //埋点的key
  final MrdButtonSizeType sizeType;
  final bool enable; //是否可点击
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
