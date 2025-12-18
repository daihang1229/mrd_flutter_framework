/// 通用工具类
///
/// 提供应用程序中常用的工具方法，包括键盘控制、时间处理、电话拨打等功能
/// 这些方法在整个应用中被广泛使用，提供基础的辅助功能
///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-04 09:53:37
/// FilePath: /individual_driver/lib/utils/url_launch_util.dart
/// Description: 通用工具方法集合
///

import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode, canLaunchUrl, launchUrl;

/// 打开链接
class URlLaunchUtils {
  // 私有构造函数，防止实例化
  URlLaunchUtils._();

  /// 拨打电话
  ///
  /// 调用系统电话应用拨打指定号码
  /// 使用url_launcher插件实现跨平台电话拨打功能
  ///
  /// [phone] 电话号码字符串
  ///
  /// 返回值：Future<bool> 表示是否成功启动拨号
  /// - true: 成功启动系统拨号应用
  /// - false: 启动失败或电话号码无效
  ///
  /// 使用场景：
  /// - 客服电话拨打
  /// - 联系人电话呼叫
  /// - 紧急联系功能
  ///
  /// 使用示例：
  /// ```dart
  /// bool success = await CommonUtils.launchPhone("10086");
  /// if (success) {
  ///   print("成功启动拨号");
  /// } else {
  ///   print("拨号失败");
  /// }
  /// ```
  ///
  /// 注意事项：
  /// - 需要设备支持电话功能
  /// - 会弹出系统拨号界面，用户需要确认拨打
  /// - 电话号码为空时会显示提示信息并返回false
  /// - 自动过滤电话号码中的非数字字符
  static Future<bool> launchPhone(String? phone) async {
    if (phone == null || phone.trim().isEmpty) {
      ToastUtils.openToast("电话号码为空");
      return false;
    }

    try {
      // 过滤非数字字符，保留+号（国际区号）
      final cleanPhone = phone.replaceAll(RegExp(r'[^\d+]'), '');

      if (cleanPhone.isEmpty) {
        ToastUtils.openToast("电话号码格式不正确");
        return false;
      }

      final uri = Uri(scheme: 'tel', path: cleanPhone);

      if (await canLaunchUrl(uri)) {
        CommonChannel.callPhoneChannel(cleanPhone);
        return true;
      } else {
        ToastUtils.openToast("设备不支持拨号功能");
        return false;
      }
    } catch (e) {
      logE('launchPhone error: $e, phone: $phone');
      ToastUtils.openToast("拨号失败");
      return false;
    }
  }

  /// 打开URL链接
  ///
  /// 使用系统默认浏览器或应用打开指定的URL链接
  /// 支持http、https、tel、mailto等多种协议
  ///
  /// [url] 要打开的URL字符串
  ///
  /// 返回值：Future<bool> 表示是否成功打开链接
  /// - true: 成功启动对应应用
  /// - false: 启动失败或URL无效
  ///
  /// 使用场景：
  /// - 打开外部网页链接
  /// - 启动邮件应用发送邮件
  /// - 打开其他应用的深度链接
  ///
  /// 使用示例：
  /// ```dart
  /// // 打开网页
  /// bool success = await CommonUtils.launchURL("https://www.jd.com");
  ///
  /// // 发送邮件
  /// bool success = await CommonUtils.launchURL("mailto:support@jd.com");
  ///
  /// // 拨打电话
  /// bool success = await CommonUtils.launchURL("tel:10086");
  /// ```
  ///
  /// 注意事项：
  /// - URL为空时会显示提示信息并返回false
  /// - 需要设备安装对应的应用才能成功打开
  /// - 会自动验证URL格式的有效性
  static Future<bool> launchURL(String? url) async {
    if (url == null || url.trim().isEmpty) {
      ToastUtils.openToast("链接地址为空");
      return false;
    }

    try {
      final uri = Uri.parse(url.trim());

      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ToastUtils.openToast("无法打开链接");
        return false;
      }
    } catch (e) {
      logE('launchURL error: $e, url: $url');
      ToastUtils.openToast("打开链接失败");
      return false;
    }
  }

}
