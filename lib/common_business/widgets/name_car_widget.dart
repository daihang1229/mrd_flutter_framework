import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
///
/// Author: liyanjun43@jd.com
/// Date: 2020-03-24 10:55:18
/// 2020-07-23 11:09:20
/// FilePath: /mrd_flutter_framworks/lib/common_business/widgets/name_car_widget.dart
/// Description: 方便引入
///
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:url_launcher/url_launcher.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-07 14:27:01
/// FilePath: /individual_driver/lib/widget/car_owner/name_car_widget.dart
/// Description:
///
class NameCarWidget extends StatelessWidget {
  final String name; //名字
  final String phone; //电话
  final bool needBg; //是否需要渐变色背景
  double leftPadding; //左边距
  NameCarWidget({
    Key key,
    @required this.name,
    @required this.phone,
    this.needBg = true,
    this.leftPadding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (leftPadding == null) {
      leftPadding = 15.w;
    }
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.w),
      decoration: needBg
          ? BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0x33ff483d),
                  Color(0xfffffff),
                ],
              ),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: leftPadding),
            child: Text(
              name.getNotNull,
              style: TextStyle(
                color: Colours.text_ff404040,
                fontSize: FontSize.font_sp16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Container(
              color: Colours.bg_ffF5D7D3,
            ),
          ),
          phone.getNotNull.isEmpty
              ? Container()
              : GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    launchURL(phone: phone.getNotNull);
                  },
                  child: Row(
                    children: [
                      Text(
                        _formatPhone(phone.getNotNull),
                        style: TextStyle(
                          fontSize: FontSize.font_sp13,
                          color: Colours.text_ff888888,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: JPatImage.loadImageFromFileOrResource(
                          'resources/phone.png',
                          package: 'individual_driver',
                          width: 26.w,
                          height: 26.w,
                        ),
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  ///
  /// description: 拨打电话[phone]是电话号码
  ///
  void launchURL({String phone}) async {
    if (phone == null || phone.isEmpty) {
      ToastUtils.openToast("电话号码为空");
      return;
    }
    String url = 'tel:' + phone;
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      logE('Could not launch $url', needCallInfo: true);
    }
  }

  //手机号加*
  String _formatPhone(String phone) {
    if (phone.length > 7) {
      return phone.replaceFirst(RegExp(r'\d{4}'), '****', 3);
    } else {
      return phone;
    }
  }
}
