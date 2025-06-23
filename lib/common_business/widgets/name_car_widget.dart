import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:url_launcher/url_launcher.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-07 14:27:01
/// FilePath: /mrd_flutter_framworks/lib/common_business/widgets/name_car_widget.dart
/// Description: 姓名电话组件
///
/// 提供一个显示姓名和电话的组件，支持点击电话图标拨打电话
/// 可选择是否显示渐变色背景
///
// ignore: must_be_immutable
/// NameCarWidget - 姓名电话组件
///
/// 显示姓名和电话信息，支持点击电话图标拨打电话
/// 可选择是否显示渐变色背景，适用于司机信息展示等场景
///
/// 核心功能:
/// - 显示姓名和电话信息
/// - 支持点击电话图标拨打电话
/// - 可选择是否显示渐变色背景
/// - 电话号码中间四位自动加密显示为****
///
/// 使用场景:w
/// - 司机信息展示
/// - 联系人信息展示
/// - 需要快速拨号的信息展示
class NameCarWidget extends StatelessWidget {
  /// 姓名
  final String name;

  /// 电话号码
  final String phone;

  /// 是否需要渐变色背景
  final bool needBg;

  /// 左边距
  double? leftPadding;

  /// 构造函数
  ///
  /// 参数:
  /// - key: Key? 组件键
  /// - name: String 要显示的姓名
  /// - phone: String 要显示的电话号码
  /// - needBg: bool 是否需要渐变色背景，默认为true
  /// - leftPadding: double? 左边距，如果为null则使用默认值15.w
  NameCarWidget({
    super.key,
    required this.name,
    required this.phone,
    this.needBg = true,
    this.leftPadding,
  });

  @override
  Widget build(BuildContext context) {
    leftPadding ??= 15.w;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.w),
      decoration: needBg
          ? const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0x33ff483d),
                  Color(0xffffffff),
                ],
              ),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: leftPadding!),
            child: Text(
              name.getNotNull,
              style: TextStyle(
                color: Colours.textBlack2,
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
                          color: Colours.textBlack4,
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

  /// 拨打电话
  ///
  /// 调用系统拨号功能拨打指定电话号码
  /// 如果电话号码为空，则显示提示信息
  ///
  /// 参数:
  /// - phone: String? 要拨打的电话号码
  void launchURL({String? phone}) async {
    if (phone == null || phone.isEmpty) {
      ToastUtils.openToast("电话号码为空");
      return;
    }
    String url = 'tel:$phone';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      logE('Could not launch $url', needCallInfo: true);
    }
  }

  /// 格式化电话号码
  ///
  /// 将电话号码中间四位替换为星号，保护用户隐私
  /// 如果电话号码长度小于等于7，则直接返回原号码
  ///
  /// 参数:
  /// - phone: String 需要格式化的电话号码
  ///
  /// 返回值:
  /// - String 格式化后的电话号码
  String _formatPhone(String phone) {
    if (phone.length > 7) {
      return phone.replaceFirst(RegExp(r'\d{4}'), '****', 3);
    } else {
      return phone;
    }
  }
}
