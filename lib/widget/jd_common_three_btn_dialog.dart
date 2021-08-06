part of jd.mrd_flutter_frameworks;

/**
 * 竖排三个按钮的dialog
 */
class JDCommonThreeBtnDialog extends Dialog {
  String _title;
  String _content;
  GestureTapCallback? _firstBtnCallBack;
  GestureTapCallback? _secondBtnCallBack;
  GestureTapCallback? _thirdBtnCallBack;
  String firstBtnText;
  String secondBtnText;
  String thirdBtnText;
  Color firstBtnColor;
  Color secondBtnColor;
  Color thirdBtnColor;
  bool clickBackGroundDismiss;

  JDCommonThreeBtnDialog(this._title, this._content, this._firstBtnCallBack, this._secondBtnCallBack, this._thirdBtnCallBack,
      {Key? key,
      this.firstBtnText = '批量',
      this.secondBtnText = '仅此单',
      this.thirdBtnText = '取消',
      this.firstBtnColor = Colours.text_ffff483d,
      this.secondBtnColor = Colours.text_ffff483d,
      this.thirdBtnColor = Colours.text_ff646464,
      this.clickBackGroundDismiss = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (!clickBackGroundDismiss) {
                return;
              }
              Navigator.pop(context);
            },
          ),
          Center(
            child: Container(
              decoration: ShapeDecoration(
                color: Colours.bg_white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(8.0),
                  ),
                ),
              ),
              width: 305.0.w,
              height: 275.0.w,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(top: 28.0.w),
                    child: Text(
                      _title == null || _title.isEmpty ? '' : _title,
                      style: TextStyle(
                        fontSize: FontSize.font_sp16,
                        color: Colours.text_ff404040,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(top: 14.0.w, left: 15.0.w, right: 15.0.w),
                      alignment: Alignment.topCenter,
                      child: Text(
                        _content == null || _content.isEmpty ? '' : _content,
                        style: TextStyle(
                          fontSize: FontSize.font_sp14,
                          color: Colours.text_ff404040,
                        ),
                      ),
                    ),
                  ),
                  CommonDivider.makeDivider(color: Colours.bg_ffE6E6E6),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _firstBtnCallBack,
                    child: Container(
                      padding: EdgeInsets.only(top: 13.0.w, bottom: 13.0.w),
                      alignment: Alignment.center,
                      child: Text(
                        firstBtnText,
                        style: TextStyle(
                          fontSize: FontSize.font_sp16,
//                      color: Colours.text_ffff483d,
                          color: firstBtnColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  CommonDivider.makeDivider(color: Colours.bg_ffE6E6E6),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _secondBtnCallBack,
                    child: Container(
                      padding: EdgeInsets.only(top: 13.0.w, bottom: 13.0.w),
                      alignment: Alignment.center,
                      child: Text(
                        secondBtnText,
                        style: TextStyle(
                          fontSize: FontSize.font_sp16,
                          color: secondBtnColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  CommonDivider.makeDivider(color: Colours.bg_ffE6E6E6),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _thirdBtnCallBack,
                    child: Container(
                      padding: EdgeInsets.only(top: 13.0.w, bottom: 13.0.w),
                      alignment: Alignment.center,
                      child: Text(
                        thirdBtnText,
                        style: TextStyle(
                          fontSize: FontSize.font_sp16,
                          color: thirdBtnColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
