///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:49:53
/// FilePath: /mrd_flutter_framworks/lib/util/jd_dialog_common_utils.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

///公用的弹框
class JDDialogCommonUtils {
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
                                  fontSize: FontSize.font_ssp16, color: Colours.textRed1, fontWeight: FontWeight.bold)),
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

  static void showCommonThreeBtnDialog(BuildContext context, String title, String content, Function()? firstBtnCallBack,
      Function()? secondBtnCallBack, Function()? thirdBtnCallBack,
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
