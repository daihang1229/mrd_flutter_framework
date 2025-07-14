part of '../mrd_flutter_framworks.dart';

/// JDConstants - 框架常量定义类
///
/// 定义框架中使用的各种静态常量，包括提示文本、图片资源路径等。
/// 集中管理常量可以提高代码的可维护性和一致性。
///
/// 核心内容：
/// - 错误提示文案
/// - 资源图片路径
/// - 包名配置
/// - 按钮文本
///
/// 使用示例：
/// ```dart
/// // 获取无数据提示文本
/// Text(JDConstants.frame_no_data_text)
///
/// // 加载错误图片
/// Image.asset(
///   JDConstants.frame_wrong_data_image_path,
///   package: JDConstants.frame_image_package
/// )
/// ```
class JDConstants {
  /// 无数据时显示的提示文本
  static const String frame_no_data_text = '当前无数据';

  /// 数据错误时显示的提示文本
  static const String frame_wrong_data_text = '网络异常,请稍后重试';

  /// 网络错误时显示的提示文本
  static const String frame_net_error_text = '世界上最遥远的距离是没有网！';

  /// 无数据时显示的图片资源路径
  static const String frame_no_data_image_path =
      'resources/no_date_task_icon.png';

  /// 数据错误时显示的图片资源路径
  static const String frame_wrong_data_image_path =
      "resources/no_date_task_icon.png";

  /// 网络错误时显示的图片资源路径
  static const String frame_net_error_image_path = "resources/no_wifi.png";

  /// 图片资源所在的包名
  static const String frame_image_package = 'mrd_flutter_framworks';

  /// 刷新按钮的文本
  static const String frame_button_text = '点击刷新';
}
