part of jd.mrd_flutter_frameworks;

enum IconToastType {
  success,
  failure,
  warn,
} //icon轻提示的类型

enum FloatToastType {
  hasClose, //有关闭按钮
  normal, //普通
} //openFloatToast的类型

//亮色的的loading
const mrdLightLoading = SpinKitRing(
  color: Color.fromRGBO(255, 255, 255, 0.5),
  size: 35,
  lineWidth: 5,
);

//暗色的的loading
const mrdDarkLoading = SpinKitRing(
  color: Color.fromRGBO(0, 0, 0, 0.5),
  size: 35,
  lineWidth: 5,
);
//toast的文本样式
const toastTextStyle = TextStyle(fontSize: 16, color: Colors.white);
//toast的背景圆角
const toastBorderRadius = BorderRadius.all(Radius.circular(4));

///普通文本的轻提示
class ToastUtils {
  static openToast(
    String? content, {
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align =
        Alignment.center, //toastContent区域在MainContent区域的对齐
    Duration? duration, //[duration] 持续时间,如果为null则不会去定时关闭,如果不为null则在到达指定时间时自动关闭
  }) {
    if (content == null || content.isEmpty) {
      return;
    }
    logI(content, needCallInfo: false);
    //提示语超过10字，使用弹框
    if (content.length > 15) {
      if (comNavigatorKey.currentContext != null) {
        JDDialogCommonUtils.showCommontDialog(
            comNavigatorKey.currentContext!, content,
            showLeftBtn: false, btn2String: "好的", btn2Event: () {
          if (comNavigatorKey.currentContext != null) {
            NavigatorUtil.pop(comNavigatorKey.currentContext!);
          }
        });
      }
    } else {
      BotToast.showText(
        text: content,
        onClose: onClose,
        contentColor: const Color.fromRGBO(0, 0, 0, 0.7),
        textStyle: toastTextStyle,
        align: align,
        duration: duration ??
            (content.length > 10
                ? const Duration(seconds: 5)
                : const Duration(seconds: 3)),
        borderRadius: toastBorderRadius,
      ); //popup a text toast;
    }
  }

////打开带有icon的轻提示
  static openIconToast({
    required IconToastType toastType,
    String? content,
    VoidCallback? onClose, //toast消失时候的回调
    AlignmentGeometry? align =
        Alignment.center, //toastContent区域在MainContent区域的对齐
    Duration? duration = const Duration(
        seconds: 2), //[duration] 持续时间,如果为null则不会去定时关闭,如果不为null则在到达指定时间时自动关闭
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
            padding: EdgeInsets.only(
                left: 14.w, right: 14.w, top: 14.w, bottom: 14.w),
            decoration: const BoxDecoration(
              color: Color.fromRGBO(0, 0, 0, 0.7),
              borderRadius: toastBorderRadius,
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
                          style: toastTextStyle,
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
    AlignmentGeometry? align =
        Alignment.center, //toastContent区域在MainContent区域的对齐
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
            padding: EdgeInsets.only(
                left: 14.w, right: 14.w, top: 14.w, bottom: 14.w),
            decoration: const BoxDecoration(
              color: Color.fromRGBO(0, 0, 0, 0.7),
              borderRadius: toastBorderRadius,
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
                          style: toastTextStyle,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : Padding(
                        padding: cupertino.EdgeInsets.only(top: 4.w),
                        child: const Text(
                          '',
                          style: toastTextStyle,
                          textAlign: TextAlign.center,
                        ),
                      )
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

  ///打开带有三角的浮层按钮
  ///
  static openFloatToast({
    required GlobalKey widgetKey, //globalKey
    FloatToastType type = FloatToastType.normal,
    bool? bgDismiss, //默认FloatToastType.normal情况点击背景可以消失，其他不消失
    required BuildContext fromContext,
    required String content,
  }) {
    bgDismiss ??= type == FloatToastType.normal;
    Size size = content.computeParagraphSize(
        textStyle: toastTextStyle, minWidth: 100.w, maxWidth: 275.w);
    double popHeight = size.height + 15.w;
    double popWidth = size.width + 30.w;
    logI('popHeight:$popHeight');
    logI('popWidth:$popWidth');
    JpatTrianglePopView.showTriangleView(
      widgetKey: widgetKey,
      fromContext: fromContext,
      item: JpatTrianglePopItem(
        itemHeight: popHeight,
        itemWidth: popWidth,
        borderRadius: toastBorderRadius,
        itemClick: () {},
        widget: Container(
          height: popHeight,
          width: popWidth,
          padding:
              EdgeInsets.only(left: 15.w, right: 15.w, top: 7.w, bottom: 7.w),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  content,
                  style: toastTextStyle,
                  textAlign: TextAlign.center,
                ),
              ),
              type == FloatToastType.normal
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: EdgeInsets.only(left: 6.w),
                        child: JPatImage.loadImageFromFileOrResource(
                          'resources/delete_white_icon.png',
                          package: 'mrd_flutter_framworks',
                          width: 20.w,
                          height: 20.w,
                        ),
                      ),
                      onTap: () {
                        JpatTrianglePopView.dismissPopupWindow();
                      },
                    ),
            ],
          ),
        ),
      ),
      needItemClickDismiss: false,
      // dismissCallback: onDismiss,
      bgDismiss: bgDismiss,
    );
  }

  static openNativeToast(String content) {
    Toast.showToast(content);
  }
}
