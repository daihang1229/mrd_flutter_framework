import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2020-03-24 10:55:18
/// 2020-07-23 11:09:20
/// FilePath: /mrd_flutter_framworks/lib/common_business/widgets/start_end_place_widget.dart
/// Description: 方便引入
///
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-07 17:39:53
/// FilePath: /individual_driver/lib/widget/car_owner/start_end_place_widget.dart
/// Description:
///
class StartEndPlaceWidget extends StatelessWidget {
  final String startStr;
  final String startBottomStr;
  final Color startColor;
  final String endStr;
  final String endBottomStr;
  final Color endColor;
  final String topStr;
  final String bottomStr;
  final EdgeInsetsGeometry? padding;
  const StartEndPlaceWidget({
    Key? key,
    required this.startStr,
    required this.startBottomStr,
    required this.endStr,
    required this.endBottomStr,
    required this.topStr,
    required this.bottomStr,
    this.padding,
    this.startColor = Colours.text_ff404040,
    this.endColor = Colours.text_ff404040,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return getDotDistance();
  }

  ///item中间显示网点的布局
  Widget getDotDistance() {
    bool beginAndEndIsNull = false;
    if (startStr.getNotNull.isEmpty && startBottomStr.getNotNull.isEmpty && endBottomStr.getNotNull.isEmpty && endStr.getNotNull.isEmpty) {
      beginAndEndIsNull = true;
    }

    EdgeInsetsGeometry pad = padding ??
        EdgeInsets.only(
          left: 5.w,
          right: 5.w,
          top: 20.0.w,
          bottom: 20.0.w,
        );
    String startBotStr = startBottomStr.getNotNull;
    return Container(
      padding: pad,
      child: Row(
        children: <Widget>[
          Expanded(
              child: Align(
            alignment: Alignment.center,
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(bottom: 10.0.w),
                    child: Text(
                      startStr.getNotNull,
                      style: TextStyle(
                        fontSize: FontSize.font_ssp16,
                        color: startColor,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Offstage(
                    offstage: startBotStr.isEmpty,
                    child: Text(
                      startBotStr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: FontSize.font_ssp13,
                        color: startColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )),
          Padding(
            padding: EdgeInsets.only(left: 5.0.w, right: 5.0.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Offstage(
                  offstage: topStr.getNotNull.isEmpty,
                  child: Text(
                    topStr.getNotNull,
                    style: TextStyle(
                      fontSize: FontSize.font_ssp12,
                      color: Colours.text_ff888888,
                    ),
                  ),
                ),
                Offstage(
                  offstage: beginAndEndIsNull,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5.0.w),
                    child: JPatImage.loadImageFromFileOrResource(
                      'resources/address_item_arrow.png',
                      package: 'individual_driver',
                    ),
                  ),
                ),
                Offstage(
                  offstage: bottomStr.getNotNull.isEmpty,
                  child: Text(
                    bottomStr.getNotNull,
                    style: TextStyle(
                      fontSize: FontSize.font_ssp12,
                      color: Colours.text_ff888888,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
              child: Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(bottom: 10.0.w),
                  child: Text(
                    endStr.getNotNull,
                    style: TextStyle(
                      fontSize: FontSize.font_ssp16,
                      color: endColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Offstage(
                  offstage: endBottomStr.getNotNull.isEmpty,
                  child: Container(
                    // padding: EdgeInsets.only(right: 10.0.w),
                    child: Text(
                      endBottomStr.getNotNull,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: FontSize.font_ssp13,
                        color: endColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
