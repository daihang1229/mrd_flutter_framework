///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:24:11
/// FilePath: /mrd_flutter_framworks/lib/base/widget/base_empty_widget.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/uitls/log_utils.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import '../config.dart';
import '../style/images.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';



///空页面
class BaseErrorContentWidget extends StatelessWidget {
  final String message;
  final String icon;
  final GestureTapCallback onOperateTap;
  final bool needErrorImage;
  ///点击空界面请求初始化数据
  final GestureTapCallback onTapInitRequest;
  final String operateName;
  BaseErrorContentWidget(this.onTapInitRequest, {this.needErrorImage = true,this.onOperateTap,this.operateName,this.message, this.icon});

  @override
  Widget build(BuildContext context) {
    var tempMessage = message == null ?  JDConstants.frame_wrong_data_text : message;
    var tempIcon = icon == null ? JDConstants.frame_net_error_image_path : icon;
    return GestureDetector(
        onTap: onTapInitRequest,
        child: JdFrameAbnormalWidget(
          onTapHandler:(){
            logI('李雁军');
            onOperateTap();
          } ,
          text: tempMessage,
          buttonText: operateName,
          imagePath: needErrorImage?tempIcon:null,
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
    return  Container(
      padding: EdgeInsets.only(bottom: 50),
      color: bgColor,
      child: SpinKitFadingCircle(
        color: Colours.bg_ff666666,
        size: 35,
      ),
    );
  }
}
