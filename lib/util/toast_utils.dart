///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/toast_utils.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

enum IconToastType {
  success,
  failure,
  warn,
} //icon轻提示的类型

//亮色的的loading
const mrdLightLoading = SpinKitRing(
  color: Color.fromRGBO(255, 255, 255, 0.5),
  size: 35,
  lineWidth: 5,
);

//黑暗的的loading
const mrdDarkLoading = SpinKitRing(
  color: Color.fromRGBO(0, 0, 0, 0.5),
  size: 35,
  lineWidth: 5,
);

///普通文本的轻提示
class ToastUtils {
  static openToast(
    String? content, {
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align = Alignment.center, //toastContent区域在MainContent区域的对齐
    Duration? duration = const Duration(seconds: 2), //[duration] 持续时间,如果为null则不会去定时关闭,如果不为null则在到达指定时间时自动关闭
  }) {
    if (content == null) {
      return;
    }
    logI(content, needCallInfo: false);
    BotToast.showText(
      text: content,
      onClose: onClose,
      contentColor: const Color.fromRGBO(0, 0, 0, 0.7),
      textStyle: const TextStyle(fontSize: 16, color: Colors.white),
      align: align,
      duration: duration,
      borderRadius: const BorderRadius.all(Radius.circular(4)),
    ); //popup a text toast;
  }

////打开带有icon的轻提示
  static openIconToast({
    required IconToastType toastType,
    String? content,
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align = Alignment.center, //toastContent区域在MainContent区域的对齐
    Duration? duration = const Duration(seconds: 2), //[duration] 持续时间,如果为null则不会去定时关闭,如果不为null则在到达指定时间时自动关闭
  }) {
    logI(toastType, needCallInfo: false);
    BotToast.showCustomText(
      onClose: onClose,
      align: align,
      duration: duration,
      toastBuilder: (textCancel) => LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Container(
            constraints: constraints.copyWith(maxWidth: 275.w, minWidth: 100.w),
            padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 14.w, bottom: 14.w),
            decoration: const BoxDecoration(
              color: Color.fromRGBO(0, 0, 0, 0.7),
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                JPatImage.loadImageFromFileOrResource(
                  toastType == IconToastType.success
                      ? 'resources/success.png'
                      : toastType == IconToastType.failure
                          ? 'resources/failure.png'
                          : toastType == IconToastType.warn
                              ? 'resources/warn.png'
                              : 'resources/success.png',
                  package: 'mrd_flutter_framworks',
                  width: 40.w,
                  height: 40.w,
                ),
                content.getNotNull.isNotEmpty
                    ? Padding(
                        padding: cupertino.EdgeInsets.only(top: 4.w),
                        child: Text(
                          content.getNotNull,
                          style: const TextStyle(fontSize: 16, color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const SizedBox.shrink()
              ],
            ),
          );
        },
      ),
    );
  }

  static CancelFunc? cancelFunc;
  ////打开loadding
  static openLoadingToast({
    String? content,
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align = Alignment.center, //toastContent区域在MainContent区域的对齐
  }) {
    logI('开始loading', needCallInfo: false);
    cancelFunc = BotToast.showCustomLoading(
      allowClick: true,
      backButtonBehavior: BackButtonBehavior.none,
      duration: null,
      onClose: onClose,
      clickClose: false,
      ignoreContentClick: false,
      align: Alignment.center,
      toastBuilder: (textCancel) => LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Container(
            constraints: constraints.copyWith(maxWidth: 275.w, minWidth: 100.w),
            padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 14.w, bottom: 14.w),
            decoration: const BoxDecoration(
              color: Color.fromRGBO(0, 0, 0, 0.7),
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 50.w,
                  width: 50.w,
                  child: mrdLightLoading,
                ),
                content.getNotNull.isNotEmpty
                    ? Padding(
                        padding: cupertino.EdgeInsets.only(top: 4.w),
                        child: Text(
                          content.getNotNull,
                          style: const TextStyle(fontSize: 16, color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const SizedBox.shrink()
              ],
            ),
          );
        },
      ),
    );
  }

//关闭loading
  static cloaseLoading() {
    logI(cancelFunc, needCallInfo: false);
    if (cancelFunc != null) {
      cancelFunc!();
      cancelFunc = null;
    }
  }

  ///此方法一般使用在dispose里面,防止因为开发人员没有主动去关闭,或者是请求api时的出现异常
  ///导致CancelFunc方法没有执行到等等,导致用户点击不了app
  static closeAllLoading() {
    BotToast.closeAllLoading();
  }
}
