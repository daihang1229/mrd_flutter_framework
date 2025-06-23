import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2020-03-24 10:55:18
/// 2020-07-23 11:09:20
/// FilePath: /mrd_flutter_framworks/lib/common_business/widgets/start_end_place_widget.dart
/// Description: 方便引入
///
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-07 17:39:53
/// FilePath: /individual_driver/lib/widget/car_owner/start_end_place_widget.dart
/// Description: 起点终点展示组件
///
/// 提供一个展示起点和终点信息的组件，支持显示地点名称和附加信息
/// 中间显示箭头图标，表示从起点到终点的方向
///
/// StartEndPlaceWidget - 起点终点展示组件
///
/// 展示起点和终点信息，包括地点名称和附加信息
/// 中间显示箭头图标，表示从起点到终点的方向
///
/// 核心功能:
/// - 展示起点和终点信息
/// - 支持显示地点名称和附加信息
/// - 中间显示箭头图标
/// - 支持自定义颜色和边距
///
/// 使用场景:
/// - 物流运输路线展示
/// - 行程信息展示
/// - 导航路线概览
class StartEndPlaceWidget extends StatelessWidget {
  /// 起点名称
  final String startStr;

  /// 起点附加信息
  final String startBottomStr;

  /// 起点文本颜色
  final Color startColor;

  /// 终点名称
  final String endStr;

  /// 终点附加信息
  final String endBottomStr;

  /// 终点文本颜色
  final Color endColor;

  /// 箭头上方显示的文本
  final String topStr;

  /// 箭头下方显示的文本
  final String bottomStr;

  /// 组件内边距
  final EdgeInsetsGeometry? padding;

  /// 构造函数
  ///
  /// 参数:
  /// - key: Key? 组件键
  /// - startStr: String 起点名称
  /// - startBottomStr: String 起点附加信息
  /// - endStr: String 终点名称
  /// - endBottomStr: String 终点附加信息
  /// - topStr: String 箭头上方显示的文本
  /// - bottomStr: String 箭头下方显示的文本
  /// - padding: EdgeInsetsGeometry? 组件内边距，如果为null则使用默认值
  /// - startColor: Color 起点文本颜色，默认为Colours.textBlack2
  /// - endColor: Color 终点文本颜色，默认为Colours.textBlack2
  const StartEndPlaceWidget({
    super.key,
    required this.startStr,
    required this.startBottomStr,
    required this.endStr,
    required this.endBottomStr,
    required this.topStr,
    required this.bottomStr,
    this.padding,
    this.startColor = Colours.textBlack2,
    this.endColor = Colours.textBlack2,
  });

  @override
  Widget build(BuildContext context) {
    return getDotDistance();
  }

  /// 构建起点终点布局
  ///
  /// 创建一个包含起点、终点和中间箭头的布局
  /// 根据传入的参数显示起点和终点的名称及附加信息
  /// 如果起点和终点信息都为空，则不显示箭头
  ///
  /// 返回值:
  /// - Widget 构建的起点终点布局组件
  Widget getDotDistance() {
    bool beginAndEndIsNull = false;
    if (startStr.getNotNull.isEmpty &&
        startBottomStr.getNotNull.isEmpty &&
        endBottomStr.getNotNull.isEmpty &&
        endStr.getNotNull.isEmpty) {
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
                      color: Colours.textBlack4,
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
                      color: Colours.textBlack4,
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
                  child: Text(
                    endBottomStr.getNotNull,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: FontSize.font_ssp13,
                      color: endColor,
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
