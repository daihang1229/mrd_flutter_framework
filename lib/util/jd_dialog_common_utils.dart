///
/// Author: 京东物流移动研发部
/// Date: 2021-06-02 17:49:53
/// FilePath: /mrd_flutter_framworks/lib/util/jd_dialog_common_utils.dart
/// Description: 通用对话框工具类，提供标准化的对话框显示功能
///
part of '../mrd_flutter_framworks.dart';

/// JDDialogCommonUtils - 通用对话框工具类
///
/// 提供标准化的对话框显示功能，包括普通双按钮对话框和三按钮对话框。
/// 统一应用内对话框样式和交互方式，提高用户体验一致性。
///
/// 核心功能：
/// - 显示标准双按钮对话框（确定/取消）
/// - 显示三按钮对话框（批量/仅此单/取消）
/// - 支持自定义按钮文本和颜色
/// - 支持自定义标题和内容
/// - 支持富文本内容
///
/// 使用示例：
/// ```dart
/// // 显示标准对话框
/// JDDialogCommonUtils.showCommontDialog(
///   context,
///   '确定要删除吗？',
///   btn1Event: () => print('取消'),
///   btn2Event: () => print('确定')
/// );
///
/// // 显示三按钮对话框
/// JDDialogCommonUtils.showCommonThreeBtnDialog(
///   context,
///   '批量操作',
///   '是否对所有订单执行此操作？',
///   () => print('批量'),
///   () => print('仅此单'),
///   () => print('取消')
/// );
/// ```
class JDDialogCommonUtils {
  /// 显示通用对话框的简化方法
  ///
  /// 此方法是showCommonDialog的简化版本，参数完全一致，
  /// 提供给习惯使用showCommontDialog命名的开发者使用
  ///
  /// 参数:
  /// - context: BuildContext? 上下文对象，可为空（使用全局导航键）
  /// - content: String 对话框内容文本
  /// - contentRichWidget: RichText? 富文本内容组件，优先级高于content
  /// - title: String? 对话框标题
  /// - btn1String: String 左侧按钮文本，默认为"取消"
  /// - btn2String: String 右侧按钮文本，默认为"确定"
  /// - btn1Color: Color? 左侧按钮颜色
  /// - btn2Color: Color? 右侧按钮颜色
  /// - btn1Event: Function? 左侧按钮点击事件
  /// - btn2Event: Function? 右侧按钮点击事件
  /// - showLeftBtn: bool 是否显示左侧按钮，默认为true
  /// - titleWidget: Widget? 自定义标题组件
  /// - contentWidget: Widget? 自定义内容组件
  /// - btn1EventFunctionWithContext: bool 左侧按钮事件是否需要context参数
  /// - btn2EventFunctionWithContext: bool 右侧按钮事件是否需要context参数
  /// - barrierDismissible: bool 点击背景是否可关闭对话框，默认为true
  /// - willPop: bool 是否允许物理返回键关闭对话框，默认为true
  static void showCommontDialog(
    BuildContext? context,
    String content, {
    RichText? contentRichWidget,
    String? title,
    String btn1String = "取消",
    String btn2String = "确定",
    Color? btn1Color,
    Color? btn2Color,
    Function? btn1Event,
    Function? btn2Event,
    bool showLeftBtn = true,
    Widget? titleWidget,
    Widget? contentWidget,
    bool btn1EventFunctionWithContext = false,
    bool btn2EventFunctionWithContext = false,
    bool barrierDismissible = true,
    bool willPop = true,
  }) {
    showCommonDialog(context, content,
        contentRichWidget: contentRichWidget,
        title: title,
        btn1String: btn1String,
        btn2String: btn2String,
        btn1Color: btn1Color,
        btn2Color: btn2Color,
        btn1Event: btn1Event,
        btn2Event: btn2Event,
        showLeftBtn: showLeftBtn,
        titleWidget: titleWidget,
        contentWidget: contentWidget,
        btn1EventFunctionWithContext: btn1EventFunctionWithContext,
        btn2EventFunctionWithContext: btn2EventFunctionWithContext,
        barrierDismissible: barrierDismissible,
        willPop: willPop);
  }

  /// 显示通用对话框
  ///
  /// 显示一个标准化的对话框，支持自定义标题、内容、按钮文本和颜色等
  ///
  /// 参数:
  /// - context: BuildContext? 上下文对象，可为空（使用全局导航键）
  /// - content: String 对话框内容文本
  /// - contentRichWidget: RichText? 富文本内容组件，优先级高于content
  /// - title: String? 对话框标题
  /// - btn1String: String 左侧按钮文本，默认为"取消"
  /// - btn2String: String 右侧按钮文本，默认为"确定"
  /// - btn1Color: Color? 左侧按钮颜色
  /// - btn2Color: Color? 右侧按钮颜色
  /// - btn1Event: Function? 左侧按钮点击事件
  /// - btn2Event: Function? 右侧按钮点击事件
  /// - showLeftBtn: bool 是否显示左侧按钮，默认为true
  /// - titleWidget: Widget? 自定义标题组件
  /// - contentWidget: Widget? 自定义内容组件
  /// - btn1EventFunctionWithContext: bool 左侧按钮事件是否需要context参数
  /// - btn2EventFunctionWithContext: bool 右侧按钮事件是否需要context参数
  /// - barrierDismissible: bool 点击背景是否可关闭对话框，默认为true
  /// - willPop: bool 是否允许物理返回键关闭对话框，默认为true
  ///
  /// 返回值:
  /// - Future<dynamic> 对话框关闭后的返回值
  static Future<dynamic> showCommonDialog(
    BuildContext? context,
    String content, {
    RichText? contentRichWidget,
    String? title,
    String btn1String = "取消",
    String btn2String = "确定",
    Color? btn1Color,
    Color? btn2Color,
    Function? btn1Event,
    Function? btn2Event,
    bool showLeftBtn = true,
    Widget? titleWidget,
    Widget? contentWidget,
    bool btn1EventFunctionWithContext = false,
    bool btn2EventFunctionWithContext = false,
    bool barrierDismissible = true,
    bool willPop = true,
  }) {
    context = context ?? comNavigatorKey.currentContext!;
    String _title = title.getNotNull;
    String _content = StringUtils.checkStringEmpty(content);
    return showDialog(
        context: context,
        barrierDismissible: barrierDismissible,
        builder: (context) {
          return WillPopScope(
            onWillPop: () async {
              return willPop;
            },
            child: JDCupertinoAlertDialog(
                title: titleWidget ??
                    (_title.isEmpty
                        ? Container()
                        : Text(_title,
                            style: TextStyle(
                                fontSize: FontSize.font_ssp16,
                                color: Colours.textBlack2,
                                fontWeight: FontWeight.bold))),
                content: Padding(
                  padding: EdgeInsets.only(top: 20.0.w),
                  child: contentWidget ??
                      (_content.isEmpty
                          ? Container()
                          : contentRichWidget ??
                              Text(
                                _content,
                                style: TextStyle(
                                    fontSize: FontSize.font_ssp14,
                                    color: Colours.textBlack2,
                                    fontWeight: FontWeight.normal,
                                    height: 1.5),
                              )),
                ),
                actions: showLeftBtn
                    ? <Widget>[
                        JDCupertinoDialogAction(
                          child: Text(
                            btn1String,
                            style: TextStyle(
                              fontSize: FontSize.font_ssp16,
                              color: btn1Color ?? Colours.textBlack2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          isDefaultAction: true,
                          onPressed: () {
                            if (btn1Event != null) {
                              if (btn1EventFunctionWithContext) {
                                btn1Event(context);
                              } else {
                                btn1Event();
                              }
                            }
                          },
                        ),
                        JDCupertinoDialogAction(
                          child: Text(btn2String,
                              style: TextStyle(
                                fontSize: FontSize.font_ssp16,
                                color: btn2Color ?? Colours.textRed1,
                                fontWeight: FontWeight.bold,
                              )),
                          isDestructiveAction: true,
                          onPressed: () {
                            if (btn2Event != null) {
                              if (btn2EventFunctionWithContext) {
                                btn2Event(context);
                              } else {
                                btn2Event();
                              }
                            }
                          },
                        )
                      ]
                    : <Widget>[
                        JDCupertinoDialogAction(
                          child: Text(btn2String,
                              style: TextStyle(
                                  fontSize: FontSize.font_ssp16,
                                  color: Colours.textRed1,
                                  fontWeight: FontWeight.bold)),
                          isDestructiveAction: true,
                          onPressed: () {
                            if (btn2Event != null) {
                              if (btn2EventFunctionWithContext) {
                                btn2Event(context);
                              } else {
                                btn2Event();
                              }
                            }
                          },
                        )
                      ]),
          );
        });
  }

  /// 显示三按钮对话框
  ///
  /// 显示一个包含三个按钮的对话框，常用于需要多选项的场景，如批量操作确认
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - title: String 对话框标题
  /// - content: String 对话框内容文本
  /// - firstBtnCallBack: Function()? 第一个按钮（通常是"批量"）的回调函数
  /// - secondBtnCallBack: Function()? 第二个按钮（通常是"仅此单"）的回调函数
  /// - thirdBtnCallBack: Function()? 第三个按钮（通常是"取消"）的回调函数
  /// - firstBtnText: String 第一个按钮文本，默认为"批量"
  /// - secondBtnText: String 第二个按钮文本，默认为"仅此单"
  /// - thirdBtnText: String 第三个按钮文本，默认为"取消"
  /// - firstBtnColor: Color 第一个按钮颜色，默认为红色
  /// - secondBtnColor: Color 第二个按钮颜色，默认为红色
  /// - thirdBtnColor: Color 第三个按钮颜色，默认为灰色
  /// - clickBackGroundDismiss: bool 点击背景是否可关闭对话框，默认为true
  static void showCommonThreeBtnDialog(
      BuildContext context,
      String title,
      String content,
      Function()? firstBtnCallBack,
      Function()? secondBtnCallBack,
      Function()? thirdBtnCallBack,
      {String firstBtnText = '批量',
      String secondBtnText = '仅此单',
      String thirdBtnText = '取消',
      Color firstBtnColor = Colours.textRed1,
      Color secondBtnColor = Colours.textRed1,
      Color thirdBtnColor = Colours.textBlack3,
      bool clickBackGroundDismiss = true}) {
    showDialog<void>(
        context: context, //BuildContext对象
        barrierDismissible: false,
        builder: (BuildContext context) {
          return JDCommonThreeBtnDialog(
            title,
            content,
            firstBtnCallBack,
            secondBtnCallBack,
            thirdBtnCallBack,
            firstBtnText: firstBtnText,
            secondBtnText: secondBtnText,
            thirdBtnText: thirdBtnText,
            firstBtnColor: firstBtnColor,
            secondBtnColor: secondBtnColor,
            thirdBtnColor: thirdBtnColor,
            clickBackGroundDismiss: clickBackGroundDismiss,
          );
        });
  }
}
