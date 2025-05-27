// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-31 16:06:51
/// FilePath: /jpat_linear_gradient_button/lib/jpat_linear_gradient_button.dart
/// Description:
///

class JpatLinearGradientButton extends StatefulWidget {
  /// 宽高
  final double height;

  /// 宽高
  final double? width;

  /// 按钮文字
  final String text;

  /// 左右渐变的颜色
  final Color leftGradientColor;

  /// 左右渐变的颜色
  final Color rightGradientColor;

  /// 边框圆角
  final double borderRadius;

  /// 阴影颜色 不传不显示
  final Color? shadowColor;

  /// 不可用颜色
  final Color disEnableColor;

  /// x、y轴阴影大小
  final double offsetX;
  final double offsetY;

  /// 阴影的虚化效果大小
  final double blurRadius;

  /// 内边距
  final EdgeInsetsGeometry padding;

  ///外编辑
  final EdgeInsetsGeometry margin;

  /// 按钮文字颜色
  final Color textColor;

  /// 按钮文字颜色
  final Color textColorDisEnable;

  /// 按钮文字大小
  final double? textSize;
  final FontWeight? fontWeight;

  ///边框颜色 不传不显示
  final Color? borderColor;

  ///边框的宽度 默认0.5
  final double borderWidth;

  ///不可用边框颜色 不传不显示
  final Color? disEnableborderColor;

  ///不可用边框的宽度 默认0.5
  final double disEnableborderWidth;

  ///是否可用
  final bool enable;

  ///点击事件
  final GestureTapCallback? onTap;

  ///双击事件
  final GestureTapCallback? onDoubleTap;

  ///设置按钮文字内边距
  final EdgeInsetsGeometry textPadding;

  ///内容Widget,可自定义widget
  final Widget? bodyWidget;
  const JpatLinearGradientButton({
    super.key,
    // 默认值
    this.height = 44.0,
    this.width = double.infinity,
    this.text = "登录",
    this.leftGradientColor = const Color(0xffE2372E),
    this.rightGradientColor = const Color(0xffE2372E),
    this.borderColor,
    this.borderRadius = 90.0,
    this.borderWidth = 0.5,
    this.disEnableborderColor,
    this.disEnableborderWidth = 0.5,
    this.shadowColor,
    this.disEnableColor = const Color(0xffE6E6E6),
    this.offsetX = 1.0,
    this.offsetY = 1.0,
    this.blurRadius = 4.0,
    this.padding = const EdgeInsets.all(0),
    this.margin = const EdgeInsets.only(left: 12, top: 12, right: 12, bottom: 12),
    this.textColor = const Color.fromRGBO(255, 255, 255, 1.0),
    this.textColorDisEnable = const Color(0xff969696),
    this.textSize,
    this.fontWeight,
    this.textPadding = const EdgeInsets.all(0),
    this.enable = true,
    this.onTap,
    this.onDoubleTap,
    this.bodyWidget,
  });

  @override
  _JpatLinearGradientButtonState createState() => _JpatLinearGradientButtonState();
}

class _JpatLinearGradientButtonState extends State<JpatLinearGradientButton> {
  bool press = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  bool _canTap = true;

  Timer? _timer;

  void _handleTap() {
    if (!widget.enable) return;
    if (!_canTap) return;
    _canTap = false;
    widget.onTap?.call();
    _timer = Timer(const Duration(milliseconds: 500), () {
      _canTap = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      onDoubleTap: widget.onDoubleTap == null
          ? null
          : () {
              if (widget.enable) widget.onDoubleTap?.call();
            },
      onTapDown: (detail) {
        setState(() {
          press = true;
        });
      },
      onTapCancel: () {
        setState(() {
          press = false;
        });
      },
      onTapUp: (detail) {
        setState(() {
          press = false;
        });
      },
      child: Container(
        height: widget.height,
        width: widget.width,
        // 两端的间隔 marginLeft、marginRight
        margin: widget.margin,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: widget.borderColor != null
                ? widget.enable
                    ? Border.all(color: widget.borderColor!, width: widget.borderWidth)
                    : Border.all(color: widget.disEnableborderColor!, width: widget.disEnableborderWidth)
                : null,
            gradient: LinearGradient(
              colors: [
                // 渐变颜色 leftGradientColor、rightGradientColor
                widget.enable ? (press ? widget.rightGradientColor : widget.leftGradientColor) : widget.disEnableColor,
                widget.enable ? (press ? widget.rightGradientColor : widget.rightGradientColor) : widget.disEnableColor,
              ],
            ), // 背景渐变
            // borderRadius 圆角的大小
            borderRadius: BorderRadius.circular(widget.borderRadius), // 90.0像素圆角
            boxShadow: widget.shadowColor != null
                ? [
                    // 阴影
                    BoxShadow(
                      // 阴影颜色 shadowColor
                      color: widget.shadowColor!,
                      // 阴影的大小 offsetX、offsetY
                      offset: Offset(widget.offsetX, widget.offsetY),
                      // 阴影的虚化效果大小
                      blurRadius: widget.blurRadius,
                    ),
                  ]
                : null,
          ),
          child: Padding(
            padding: widget.padding,
            child: Center(
              child: widget.bodyWidget ??
                  Container(
                    padding: widget.textPadding,
                    child: Text(
                      // 字体内容 text
                      widget.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        // 字体颜色 textColor
                        color: widget.enable ? widget.textColor : widget.textColorDisEnable,
                        // 字体大小 textSize
                        fontSize: widget.textSize ?? 18,
                        fontWeight: widget.fontWeight,
                      ),
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
