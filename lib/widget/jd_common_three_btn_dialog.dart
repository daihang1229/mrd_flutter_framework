///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/jd_common_three_btn_dialog.dart
/// Description: 三按钮对话框组件，提供垂直排列的三个按钮的对话框
///
part of '../mrd_flutter_framworks.dart';

/// JDCommonThreeBtnDialog - 三按钮对话框组件
///
/// 提供垂直排列的三个按钮的对话框，支持:
/// - 自定义标题和内容
/// - 自定义三个按钮的文本和颜色
/// - 自定义按钮点击回调
/// - 控制点击背景是否关闭对话框
///
/// 使用场景:
/// - 需要提供多个选项的确认对话框
/// - 需要用户在三个选项中进行选择的场景
/// - 批量操作与单个操作选择的场景
// ignore: must_be_immutable
class JDCommonThreeBtnDialog extends Dialog {
  /// 对话框标题
  final String _title;

  /// 对话框内容
  final String _content;

  /// 第一个按钮点击回调
  final GestureTapCallback? _firstBtnCallBack;

  /// 第二个按钮点击回调
  final GestureTapCallback? _secondBtnCallBack;

  /// 第三个按钮点击回调
  final GestureTapCallback? _thirdBtnCallBack;

  /// 第一个按钮文本，默认为"批量"
  String firstBtnText;

  /// 第二个按钮文本，默认为"仅此单"
  String secondBtnText;

  /// 第三个按钮文本，默认为"取消"
  String thirdBtnText;

  /// 第一个按钮文本颜色，默认为红色
  Color firstBtnColor;

  /// 第二个按钮文本颜色，默认为红色
  Color secondBtnColor;

  /// 第三个按钮文本颜色，默认为灰色
  Color thirdBtnColor;

  /// 点击背景是否关闭对话框，默认为true
  bool clickBackGroundDismiss;

  /// 构造函数
  ///
  /// 创建一个三按钮对话框
  ///
  /// 参数:
  /// - _title: 对话框标题
  /// - _content: 对话框内容
  /// - _firstBtnCallBack: 第一个按钮点击回调
  /// - _secondBtnCallBack: 第二个按钮点击回调
  /// - _thirdBtnCallBack: 第三个按钮点击回调
  /// - key: 组件标识符
  /// - firstBtnText: 第一个按钮文本，默认为"批量"
  /// - secondBtnText: 第二个按钮文本，默认为"仅此单"
  /// - thirdBtnText: 第三个按钮文本，默认为"取消"
  /// - firstBtnColor: 第一个按钮文本颜色，默认为红色
  /// - secondBtnColor: 第二个按钮文本颜色，默认为红色
  /// - thirdBtnColor: 第三个按钮文本颜色，默认为灰色
  /// - clickBackGroundDismiss: 点击背景是否关闭对话框，默认为true
  JDCommonThreeBtnDialog(this._title, this._content, this._firstBtnCallBack,
      this._secondBtnCallBack, this._thirdBtnCallBack,
      {super.key,
      this.firstBtnText = '批量',
      this.secondBtnText = '仅此单',
      this.thirdBtnText = '取消',
      this.firstBtnColor = Colours.textRed1,
      this.secondBtnColor = Colours.textRed1,
      this.thirdBtnColor = Colours.textBlack3,
      this.clickBackGroundDismiss = true});

  /// 构建对话框UI
  ///
  /// 创建一个包含标题、内容和三个垂直排列按钮的对话框
  ///
  /// 参数:
  /// - context: 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的对话框组件
  @override
  Widget build(BuildContext context) {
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
              decoration: const ShapeDecoration(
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
                      _title.isEmpty ? '' : _title,
                      style: TextStyle(
                        fontSize: FontSize.font_sp16,
                        color: Colours.textBlack2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(
                          top: 14.0.w, left: 15.0.w, right: 15.0.w),
                      alignment: Alignment.topCenter,
                      child: Text(
                        _content.isEmpty ? '' : _content,
                        style: TextStyle(
                          fontSize: FontSize.font_sp14,
                          color: Colours.textBlack2,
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
//                      color: Colours.textRed1,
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
