///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/toast_utils.dart
/// Description: Toast提示工具类，提供各种样式的Toast提示功能
///
part of '../mrd_flutter_framworks.dart';

/// 定义带图标的Toast类型
///
/// 用于指定带图标Toast的样式
enum IconToastType {
  /// 成功提示，显示成功图标
  success,

  /// 失败提示，显示失败图标
  failure,

  /// 警告提示，显示警告图标
  warn,
}

/// 定义浮动Toast类型
///
/// 用于指定浮动Toast的样式
enum FloatToastType {
  /// 带关闭按钮的浮动Toast
  hasClose,

  /// 普通浮动Toast，无关闭按钮
  normal,
}

/// 亮色主题的loading动画
///
/// 白色环形加载动画，用于深色背景
const mrdLightLoading = SpinKitRing(
  color: Color.fromRGBO(255, 255, 255, 0.5),
  size: 35,
  lineWidth: 5,
);

/// 暗色主题的loading动画
///
/// 黑色环形加载动画，用于浅色背景
const mrdDarkLoading = SpinKitRing(
  color: Color.fromRGBO(0, 0, 0, 0.5),
  size: 35,
  lineWidth: 5,
);

/// Toast的文本样式
///
/// 统一的Toast文本样式，白色16号字体
const toastTextStyle = TextStyle(fontSize: 16, color: Colors.white);

/// Toast的背景圆角
///
/// 统一的Toast背景圆角样式，4像素圆角
const toastBorderRadius = BorderRadius.all(Radius.circular(4));

/// ToastUtils - Toast提示工具类
///
/// 提供各种样式的Toast提示功能，包括普通文本Toast、带图标Toast、加载中Toast和浮动Toast
/// 基于bot_toast包实现，提供统一的Toast样式和API
///
/// 核心功能:
/// - 显示普通文本Toast
/// - 显示带图标的Toast（成功、失败、警告）
/// - 显示加载中Toast
/// - 显示浮动Toast
/// - 关闭Toast
///
/// 使用场景:
/// - 操作结果反馈
/// - 加载状态提示
/// - 错误信息展示
/// - 轻量级通知
class ToastUtils {
  /// 显示普通文本Toast
  ///
  /// 显示一个简单的文本Toast提示
  ///
  /// 参数:
  /// - content: String? Toast显示的内容
  /// - context: BuildContext? 构建上下文（可选）
  /// - onClose: VoidCallback? Toast消失时的回调函数
  /// - align: AlignmentGeometry? Toast在屏幕中的对齐方式，默认居中
  /// - duration: Duration? Toast显示的持续时间，如果为null则根据内容长度自动设置
  ///
  /// 使用示例:
  /// ```dart
  /// ToastUtils.openToast('操作成功');
  /// ```
  static openToast(
    String? content, {
    BuildContext? context,
    VoidCallback? onClose,
    AlignmentGeometry? align = Alignment.center,
    Duration? duration,
  }) {
    if (content == null || content.isEmpty) {
      return;
    }
    logI(content, needCallInfo: false);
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
    );
  }

  /// 显示带图标的Toast
  ///
  /// 显示一个带有图标的Toast提示，可以是成功、失败或警告图标
  ///
  /// 参数:
  /// - toastType: IconToastType Toast的类型，决定显示的图标
  /// - content: String? Toast显示的文本内容
  /// - onClose: VoidCallback? Toast消失时的回调函数
  /// - align: AlignmentGeometry? Toast在屏幕中的对齐方式，默认居中
  /// - duration: Duration? Toast显示的持续时间，默认2秒
  ///
  /// 使用示例:
  /// ```dart
  /// ToastUtils.openIconToast(toastType: IconToastType.success, content: '保存成功');
  /// ```
  static openIconToast({
    required IconToastType toastType,
    String? content,
    VoidCallback? onClose,
    AlignmentGeometry? align = Alignment.center,
    Duration? duration = const Duration(seconds: 2),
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

  /// 用于取消loading的函数
  static CancelFunc? cancelFunc;

  /// 显示加载中的Toast
  ///
  /// 显示一个带有加载动画的Toast，可以包含文本提示
  ///
  /// 参数:
  /// - content: String? 加载提示的文本内容
  /// - onClose: VoidCallback? Toast消失时的回调函数
  /// - align: AlignmentGeometry? Toast在屏幕中的对齐方式，默认居中
  /// - isCloseAllHistoryLoading: bool 是否在显示本次loading前关闭历史所有loading，默认true
  ///
  /// 返回值:
  /// - CancelFunc? 用于关闭当前显示的loading Toast的函数
  ///
  /// 使用示例:
  /// ```dart
  /// var cancel = ToastUtils.openLoadingToast(content: '加载中...');
  /// // 稍后关闭
  /// cancel?.call();
  /// ```
  ///
  /// 注意事项:
  /// - 此Loading遮罩全屏，期间不可点击Loading外部区域，物理返回键被拦截
  /// - 若isCloseAllHistoryLoading为true，则会自动关闭之前所有的loading Toast
  static CancelFunc? openLoadingToast(
      {String? content,
      VoidCallback? onClose,
      AlignmentGeometry? align = Alignment.center,
      bool isCloseAllHistoryLoading = true}) {
    logI('开始loading', needCallInfo: false);
    if (isCloseAllHistoryLoading) {
      closeAllLoading();
    }
    cancelFunc = BotToast.showCustomLoading(
      // loading 出现 不允许toastBuilder外区域点击
      allowClick: false,
      // none:不做任何处理,返回键会pop当前page; ignore:拦截物理返回键,close:关闭本次loading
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
    return cancelFunc;
  }

  /// 关闭loading Toast（已废弃）
  ///
  /// 请使用closeLoading()方法代替
  @Deprecated('Use closeLoading() instead')
  static cloaseLoading() {
    logI(cancelFunc, needCallInfo: false);
    if (cancelFunc != null) {
      cancelFunc!();
      cancelFunc = null;
    }
  }

  /// 关闭当前显示的loading Toast
  ///
  /// 关闭由openLoadingToast方法显示的loading Toast
  ///
  /// 使用示例:
  /// ```dart
  /// ToastUtils.openLoadingToast(content: '加载中...');
  /// // 稍后关闭
  /// ToastUtils.closeLoading();
  /// ```
  static closeLoading() {
    logI(cancelFunc, needCallInfo: false);
    if (cancelFunc != null) {
      cancelFunc!();
      cancelFunc = null;
    }
  }

  /// 关闭所有正在显示的loading Toast
  ///
  /// 此方法通常用于在dispose中调用，防止因开发人员未主动关闭或API请求异常
  /// 导致CancelFunc方法未执行，从而影响用户交互
  ///
  /// 使用示例:
  /// ```dart
  /// @override
  /// void dispose() {
  ///   ToastUtils.closeAllLoading();
  ///   super.dispose();
  /// }
  /// ```
  static closeAllLoading() {
    BotToast.closeAllLoading();
  }

  /// 显示带有三角形指示器的浮动Toast
  ///
  /// 显示一个带有三角形指示器的浮动Toast，可以指向特定的UI元素
  ///
  /// 参数:
  /// - widgetKey: GlobalKey 用于定位Toast位置的GlobalKey
  /// - type: FloatToastType Toast类型，决定是否显示关闭按钮，默认为normal
  /// - bgDismiss: bool? 点击背景是否关闭Toast，默认为normal类型时可关闭
  /// - fromContext: BuildContext 构建上下文
  /// - content: String Toast显示的文本内容
  ///
  /// 使用示例:
  /// ```dart
  /// // 在widget中定义一个GlobalKey
  /// final GlobalKey buttonKey = GlobalKey();
  ///
  /// // 在按钮上使用这个key
  /// ElevatedButton(
  ///   key: buttonKey,
  ///   onPressed: () {
  ///     ToastUtils.openFloatToast(
  ///       widgetKey: buttonKey,
  ///       fromContext: context,
  ///       content: '这是一个提示',
  ///     );
  ///   },
  ///   child: Text('显示提示'),
  /// )
  /// ```
  static openFloatToast({
    required GlobalKey widgetKey,
    FloatToastType type = FloatToastType.normal,
    bool? bgDismiss,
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

  /// 显示原生Toast（已废弃）
  ///
  /// 请使用openToast()方法代替
  ///
  /// 参数:
  /// - content: String 提示内容
  @Deprecated('Use openToast() instead')
  static openNativeToast(String content) {
    Toast.showToast(content);
  }
}
