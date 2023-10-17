///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-03 15:29:22
/// FilePath: /mrd_flutter_framworks/lib/widget/common_center_dialog.dart
/// Description:
///
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:mrd_flutter_framworks/base/config.dart';

class CommonCenterDialog {
  /// title:标题
  /// contentWidget:自定义内容widget;
  /// content: 默认显示文字
  /// okButtonTitle：确认按钮的文字，如果为空，则不显示这个按钮
  /// cancelButtonTitle：取消按钮的文字，如果为空，则不显示这个按钮
  /// okCallback：确认回调
  /// cancelCallback：取消回调
  /// dismissByCallBack 回调是否关闭界面
  static Future show(
    BuildContext context, {
    String title = "",
    String content = "",
    Color? contentColor,
    Widget? contentWidget,
    String okButtonTitle = "确认",
    String cancelButtonTitle = "取消",
    final VoidCallback? okCallback,
    final VoidCallback? cancelCallback,
    bool dismissByCallBack = true,
    double? width,
    double marginTop = 30,
  }) {
    context = comNavigatorKey.currentContext!;
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return BaseDialog(
            title: title,
            content: content,
            contentColor: contentColor ?? const Color(0xFF646464),
            contentWidget: contentWidget,
            okButtonTitle: okButtonTitle,
            cancelButtonTitle: cancelButtonTitle,
            okCallback: okCallback,
            cancelCallback: cancelCallback,
            dismissByCallBack: dismissByCallBack,
            width: width,
            marginTop: marginTop,
          );
        });
  }
}

class BaseDialog extends StatefulWidget {
  final String title;
  final Widget? contentWidget;
  final String content;
  final Color contentColor;
  final String okButtonTitle;
  final String cancelButtonTitle;
  final VoidCallback? okCallback;
  final VoidCallback? cancelCallback;
  final double marginTop;
  final bool dismissByCallBack;
  final double? width;

  const BaseDialog({
    Key? key,
    this.title = "",
    this.contentWidget,
    this.content = "",
    this.contentColor = const Color(0xFF646464),
    this.okButtonTitle = "确认",
    this.cancelButtonTitle = "取消",
    this.okCallback,
    this.cancelCallback,
    required this.marginTop,
    this.dismissByCallBack = true,
    this.width,
  }) : super(key: key);

  @override
  createState() => _BaseDialogState();
}

class _BaseDialogState extends State<BaseDialog> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: const MediaQueryData(),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 0,
          sigmaY: 0,
        ),
        child: Container(
          color: Colors.black.withAlpha(0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _createDialog(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _createDialog() {
    double width = widget.width ?? MediaQuery.of(context).size.width * 0.75;
    return SizedBox(
      width: width,
      child: Card(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4))),
        color: const Color(0xFFFFFFFF),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(top: widget.marginTop),
                child: Column(children: <Widget>[
                  widget.title.isEmpty
                      ? Container()
                      : Text(
                          widget.title,
                          style: const TextStyle(fontSize: 15, color: Color(0xFF323232), fontWeight: FontWeight.w500),
                        ),
                  widget.contentWidget == null
                      ? Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsets.only(top: 10, bottom: 26),
                          child: Text(
                            widget.content,
                            style: TextStyle(
                              fontSize: 15,
                              color: widget.contentColor,
                            ),
                          ),
                        )
                      : widget.contentWidget!
                ])),
            Container(
              color: const Color(0xFFE6E6E6),
              height: 0.5,
            ),
            Row(
              children: <Widget>[
                widget.cancelButtonTitle.getNotNull.isEmpty
                    ? Container()
                    : Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (widget.dismissByCallBack) Navigator.of(context).pop(false);
                            if (widget.cancelCallback != null) {
                              widget.cancelCallback!();
                            }
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 50,
                              child: Text(
                                widget.cancelButtonTitle,
                                style: const TextStyle(fontSize: 17, color: Color(0xFF646464)),
                              )),
                        ),
                      ),
                (widget.okButtonTitle.getNotNull.isEmpty || widget.cancelButtonTitle.getNotNull.isEmpty)
                    ? Container()
                    : Container(
                        color: const Color(0xFFE6E6E6),
                        width: 0.5,
                        height: 50,
                      ),
                widget.okButtonTitle.getNotNull.isEmpty
                    ? Container()
                    : Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (widget.dismissByCallBack) Navigator.of(context).pop(true);
                            if (widget.okCallback != null) {
                              widget.okCallback!();
                            }
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 50,
                              child: Text(
                                widget.okButtonTitle,
                                style: const TextStyle(fontSize: 17, color: Color(0xFFF51616)),
                              )),
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
