///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-03 15:29:22
/// FilePath: /mrd_flutter_framworks/lib/widget/common_center_dialog.dart
/// Description: 通用居中对话框组件，提供标准化的对话框展示功能
///
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:mrd_flutter_framworks/base/config.dart';

/// CommonCenterDialog - 通用居中对话框工具类
///
/// 提供静态方法用于显示标准化的居中对话框，支持:
/// - 自定义标题和内容
/// - 自定义按钮文本和回调
/// - 自定义内容组件
/// - 控制对话框尺寸和样式
///
/// 使用场景:
/// - 需要向用户展示提示信息
/// - 需要用户确认操作
/// - 需要用户在多个选项中进行选择
class CommonCenterDialog {
  /// 显示居中对话框
  ///
  /// 参数说明:
  /// - title: 对话框标题
  /// - contentWidget: 自定义内容组件
  /// - content: 默认显示文本内容
  /// - contentColor: 内容文本颜色
  /// - okButtonTitle: 确认按钮文本，为空则不显示
  /// - cancelButtonTitle: 取消按钮文本，为空则不显示
  /// - okCallback: 确认按钮点击回调
  /// - cancelCallback: 取消按钮点击回调
  /// - dismissByCallBack: 点击按钮后是否自动关闭对话框
  /// - width: 对话框宽度，默认为屏幕宽度的75%
  /// - marginTop: 顶部内边距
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

/// BaseDialog - 对话框基础组件
///
/// 实现了对话框的核心UI和交互逻辑，包括:
/// - 标题和内容的展示
/// - 确认和取消按钮的处理
/// - 自定义内容组件的支持
/// - 对话框尺寸和样式的控制
///
/// 通常不直接使用，而是通过CommonCenterDialog.show方法调用
class BaseDialog extends StatefulWidget {
  /// 对话框标题
  final String title;

  /// 自定义内容组件，优先级高于content
  final Widget? contentWidget;

  /// 对话框文本内容
  final String content;

  /// 内容文本颜色
  final Color contentColor;

  /// 确认按钮文本，为空则不显示
  final String okButtonTitle;

  /// 取消按钮文本，为空则不显示
  final String cancelButtonTitle;

  /// 确认按钮点击回调
  final VoidCallback? okCallback;

  /// 取消按钮点击回调
  final VoidCallback? cancelCallback;

  /// 顶部内边距
  final double marginTop;

  /// 点击按钮后是否自动关闭对话框
  final bool dismissByCallBack;

  /// 对话框宽度，默认为屏幕宽度的75%
  final double? width;

  /// 构造函数
  ///
  /// 参数:
  /// - key: 组件标识符
  /// - title: 对话框标题
  /// - contentWidget: 自定义内容组件
  /// - content: 对话框文本内容
  /// - contentColor: 内容文本颜色
  /// - okButtonTitle: 确认按钮文本
  /// - cancelButtonTitle: 取消按钮文本
  /// - okCallback: 确认按钮点击回调
  /// - cancelCallback: 取消按钮点击回调
  /// - marginTop: 顶部内边距
  /// - dismissByCallBack: 点击按钮后是否自动关闭对话框
  /// - width: 对话框宽度
  const BaseDialog({
    super.key,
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
  });

  @override
  createState() => _BaseDialogState();
}

/// _BaseDialogState - BaseDialog的状态类
///
/// 负责构建对话框UI和处理交互逻辑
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

  /// 创建对话框内容
  ///
  /// 构建对话框的具体内容，包括:
  /// - 标题区域
  /// - 内容区域（文本或自定义组件）
  /// - 按钮区域（确认和取消按钮）
  ///
  /// 返回值:
  /// - Widget 对话框内容组件
  Widget _createDialog() {
    double width = widget.width ?? MediaQuery.of(context).size.width * 0.75;
    return SizedBox(
      width: width,
      child: Card(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4))),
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
                          style: const TextStyle(
                              fontSize: 15,
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500),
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
                            if (widget.dismissByCallBack)
                              Navigator.of(context).pop(false);
                            if (widget.cancelCallback != null) {
                              widget.cancelCallback!();
                            }
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 50,
                              child: Text(
                                widget.cancelButtonTitle,
                                style: const TextStyle(
                                    fontSize: 17, color: Color(0xFF646464)),
                              )),
                        ),
                      ),
                (widget.okButtonTitle.getNotNull.isEmpty ||
                        widget.cancelButtonTitle.getNotNull.isEmpty)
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
                            if (widget.dismissByCallBack)
                              Navigator.of(context).pop(true);
                            if (widget.okCallback != null) {
                              widget.okCallback!();
                            }
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 50,
                              child: Text(
                                widget.okButtonTitle,
                                style: const TextStyle(
                                    fontSize: 17, color: Color(0xFFF51616)),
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
