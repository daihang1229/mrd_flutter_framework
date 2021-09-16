///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/ToastUtils.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class ToastUtils {
  static openToast(
    String? content, {
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align = const Alignment(0, 0.8), //toastContent区域在MainContent区域的对齐
    Duration? duration = const Duration(seconds: 2), //[duration] 持续时间,如果为null则不会去定时关闭,如果不为null则在到达指定时间时自动关闭
  }) async {
    if (content == null) {
      return;
    }
    logI(content, needCallInfo: false);
    BotToast.showText(
      text: content,
      onClose: onClose,
      align: align,
      duration: duration,
    ); //popup a text toast;
  }
}
