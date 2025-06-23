part of jd.mrd_flutter_frameworks;

/// NativeUtils - 原生功能调用工具类
///
/// 提供Flutter与原生平台功能交互的工具方法，如拨打电话等。
/// 通过URL Scheme实现与系统功能的交互。
///
/// 核心功能：
/// - 拨打电话
/// - 其他原生功能调用（可扩展）
///
/// 使用示例：
/// ```dart
/// // 拨打电话
/// NativeUtils.callNum('10086');
/// ```
class NativeUtils {
  /// 拨打电话
  ///
  /// 通过tel: URL Scheme调用系统电话功能拨打指定号码
  ///
  /// 参数:
  /// - phone: String 需要拨打的电话号码
  ///
  /// 异常处理:
  /// - 如果电话号码为空，会显示提示并返回
  /// - 如果无法启动拨号功能，会在控制台输出错误信息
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
