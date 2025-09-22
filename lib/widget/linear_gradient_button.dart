// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:flutter/material.dart';

class LinearGradientButton extends StatefulWidget {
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

  const LinearGradientButton({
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
  _LinearGradientButtonState createState() => _LinearGradientButtonState();
}

class _LinearGradientButtonState extends State<LinearGradientButton> {
  final ValueNotifier<bool> _pressing = ValueNotifier(false);

  @override
  void dispose() {
    _pressing.dispose();
    _timer?.cancel();
    super.dispose();
  }

  bool _canTap = true;

  Timer? _timer;

  void _handleTap() {
    if (!_canTap || !widget.enable) return;
    _canTap = false;
    widget.onTap?.call();
    _timer = Timer(const Duration(milliseconds: 500), () {
      _canTap = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        _pressing.value = true;
      },
      onPointerUp: (_) {
        _pressing.value = false;
      },
      onPointerCancel: (_) {
        _pressing.value = false;
      },
      child: GestureDetector(
        onTap: _handleTap,
        onDoubleTap: widget.onDoubleTap == null
            ? null
            : () {
                if (widget.enable) widget.onDoubleTap?.call();
              },
        child: ValueListenableBuilder<bool>(
          valueListenable: _pressing,
          builder: (context, press, child) {
            return Container(
              height: widget.height,
              width: widget.width,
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
                      widget.enable
                          ? (press ? widget.rightGradientColor : widget.leftGradientColor)
                          : widget.disEnableColor,
                      widget.enable
                          ? (press ? widget.rightGradientColor : widget.rightGradientColor)
                          : widget.disEnableColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  boxShadow: widget.shadowColor != null
                      ? [
                          BoxShadow(
                            color: widget.shadowColor!,
                            offset: Offset(widget.offsetX, widget.offsetY),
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
                            widget.text,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: widget.enable ? widget.textColor : widget.textColorDisEnable,
                              fontSize: widget.textSize ?? 18,
                              fontWeight: widget.fontWeight,
                            ),
                          ),
                        ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
