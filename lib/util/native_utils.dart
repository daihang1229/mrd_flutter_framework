///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/native_utils.dart
/// Description: 原生功能工具类，提供与设备原生功能交互的方法
///
part of '../mrd_flutter_framworks.dart';

/// NativeUtils - 原生功能工具类
///
/// 提供与设备原生功能交互的方法，如拨打电话等
/// 基于url_launcher包实现功能调用
///
/// 核心功能:
/// - 拨打电话
///
/// 使用场景:
/// - 需要从应用内拨打电话
/// - 联系客服或紧急联系人
/// - 业务流程中需要电话沟通的场景
class NativeUtils {
  /// 拨打电话
  ///
  /// 调用系统拨号功能拨打指定电话号码
  /// 如果电话号码为空，则显示提示信息
  ///
  /// 参数:
  /// - phone: String 要拨打的电话号码
  ///
  /// 使用示例:
  /// ```dart
  /// NativeUtils.callNum('10086');
  /// ```
  static void callNum(String phone) async {
    if (ObjectUtil.isEmpty(phone)) {
      ToastUtils.openToast("电话号码为空");
      return;
    }

    String url = 'tel:$phone';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print('不能访问');
    }
  }
}
