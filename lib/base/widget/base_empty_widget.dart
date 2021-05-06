///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:24:11
/// FilePath: /jpat_flutter_framworks/lib/base/widget/jpat_base_empty_widget.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import '../config.dart';
import '../style/images.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';


///带按钮的空界面
class BaseEmptyContentWidget extends StatelessWidget {
  final String message;
  final String icon;
  final GestureTapCallback onOperateTap;

  ///点击空界面请求初始化数据
  final GestureTapCallback onTapInitRequest;
  final String operateName;
  BaseEmptyContentWidget(
      {this.message, this.operateName = '点击刷新', this.icon, this.onOperateTap, @required this.onTapInitRequest});

  @override
  Widget build(BuildContext context) {
    var tempMessage = message == null ? "暂无内容" : message;
    var tempIcon = icon == null ? ComImageRes.icon_common_page_empty : icon;
    return GestureDetector(
        onTap: onTapInitRequest,
        child: JdFrameAbnormalWidget(
          onTapHandler: onOperateTap,
          text: tempMessage,
          buttonText: operateName,
          imagePath: tempIcon,
          imagePackage: Config.PACKAGE_MRD,
        ));
  }
}

///空页面
class BaseErrorContentWidget extends StatelessWidget {
  final String message;
  final String icon;
  final GestureTapCallback onOperateTap;

  ///点击空界面请求初始化数据
  final GestureTapCallback onTapInitRequest;
  final String operateName;
  BaseErrorContentWidget(this.onTapInitRequest, {this.onOperateTap,this.operateName,this.message, this.icon});

  @override
  Widget build(BuildContext context) {
    var tempMessage = message == null ?  "网络异常，请链接网络重试" : message;
    var tempIcon = icon == null ? ComImageRes.icon_no_network : icon;
    return GestureDetector(
        onTap: onTapInitRequest,
        child: JdFrameAbnormalWidget(
          onTapHandler: onOperateTap,
          text: tempMessage,
          buttonText: operateName,
          imagePath: tempIcon,
          imagePackage: Config.PACKAGE_MRD,
        ));
  }
}

//加载框
class EmptyInnerProgressWidget extends StatelessWidget {
  final Color bgColor;
  EmptyInnerProgressWidget({this.bgColor});

  @override
  Widget build(BuildContext context) {
    return new Container(
      padding: EdgeInsets.only(bottom: 50),
      color: bgColor,
      child: SpinKitFadingCircle(
        color: Colours.bg_ff666666,
        size: 35,
      ),
    );
  }
}
