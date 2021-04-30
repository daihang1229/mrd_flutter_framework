part of jd.mrd_flutter_frameworks;

///公用的弹框
class JDDialogCommonUtils {
  static void showCommontDialog(
    BuildContext context,
    String content, {
    RichText contentRichWidget,
    String title,
    String btn1String = "取消",
    String btn2String = "确定",
    Function btn1Event,
    Function btn2Event,
    bool showLeftBtn = true,
    bool isNeedaction = true, // 是否需要底部按钮actions
    Widget titleWidget,
    Widget contentWidget,
    bool btn1EventFunctionWithContext = false,
    bool btn2EventFunctionWithContext = false,
    bool barrierDismissible = true,
  }) {
    String _title = StringUtils.checkStringEmpty(title);
    String _content = StringUtils.checkStringEmpty(content);
    showDialog(
        context: context,
        barrierDismissible: barrierDismissible,
        builder: (context) {
          return JDCupertinoAlertDialog(
              title: titleWidget == null
                  ? _title.isEmpty
                      ? Container()
                      : Text(_title, style: TextStyle(fontSize: FontSize.font_ssp16, color: Colours.text_ff404040, fontWeight: FontWeight.bold))
                  : titleWidget,
              content: Padding(
                padding: EdgeInsets.only(top: 20.0.w),
                child: contentWidget == null
                    ? _content.isEmpty
                        ? Container()
                        : contentRichWidget != null
                            ? contentRichWidget
                            : Text(
                                _content,
                                style: TextStyle(
                                    fontSize: FontSize.font_ssp14, color: Colours.text_ff404040, fontWeight: FontWeight.normal, height: 1.5),
                              )
                    : contentWidget,
              ),
              actions: isNeedaction
                  ? showLeftBtn
                      ? <Widget>[
                          JDCupertinoDialogAction(
                            child: Text(
                              btn1String,
                              style: TextStyle(fontSize: FontSize.font_ssp16, color: Colours.text_ff404040, fontWeight: FontWeight.bold),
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
                                style: TextStyle(fontSize: FontSize.font_ssp16, color: Colours.text_ffff483d, fontWeight: FontWeight.bold)),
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
                                style: TextStyle(fontSize: FontSize.font_ssp16, color: Colours.text_ffff483d, fontWeight: FontWeight.bold)),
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
                  : []);
        });
  }

  static void showCommonThreeBtnDialog(
      BuildContext context, String title, String content, Function firstBtnCallBack, Function secondBtnCallBack, Function thirdBtnCallBack,
      {String firstBtnText = '批量',
      String secondBtnText = '仅此单',
      String thirdBtnText = '取消',
      Color firstBtnColor = Colours.text_ffff483d,
      Color secondBtnColor = Colours.text_ffff483d,
      Color thirdBtnColor = Colours.text_ff646464,
      bool clickBackGroundDismiss = true}) {
    showDialog<Null>(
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
