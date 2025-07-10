///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/text_button.dart
/// Description: 自定义文本按钮组件，提供统一的按钮样式和点击事件处理
///
part of '../mrd_flutter_framworks.dart';

/// 点击事件处理器函数类型
///
/// 用于处理按钮点击事件的回调函数
typedef OnTapHandler = void Function();

/// MRDTextButton - 自定义文本按钮组件
///
/// 提供统一样式的文本按钮，具有渐变背景色和圆角边框
///
/// 核心功能:
/// - 显示自定义文本内容
/// - 处理点击事件
/// - 统一的按钮样式（渐变背景、圆角）
///
/// 使用场景:
/// - 需要统一样式的按钮
/// - 需要处理点击事件的场景
/// - 作为操作按钮使用
class MRDTextButton extends StatefulWidget {
  /// 按钮显示的文本内容
  final String textContent;

  /// 点击事件处理器
  final OnTapHandler? onTapHandler;

  /// 构造函数
  ///
  /// 创建一个自定义文本按钮
  ///
  /// 参数:
  /// - textContent: 按钮显示的文本内容，默认为空字符串
  /// - onTapHandler: 点击事件处理器，可选
  /// - key: 组件标识符，可选
  const MRDTextButton({this.textContent = '', this.onTapHandler, super.key});

  @override
  MRDTextButtonState createState() => MRDTextButtonState();
}

/// MRDTextButtonState - MRDTextButton的状态类
///
/// 负责管理按钮的状态和构建UI
class MRDTextButtonState extends State<MRDTextButton> {
  /// 处理点击事件
  ///
  /// 当按钮被点击时调用，执行传入的onTapHandler回调函数
  void _handleTap() {
    if (widget.onTapHandler != null) widget.onTapHandler!();
  }

  /// 构建按钮UI
  ///
  /// 创建一个带有渐变背景和圆角的按钮，显示指定的文本内容
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的按钮UI组件
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        behavior: HitTestBehavior.opaque, // 确保透明区域也能接收点击事件
        onTap: _handleTap,
        child: Container(
          child: Center(
              child: Text(
            widget.textContent,
            style: TextStyle(
                fontSize: FontSize.font_sp14, color: Colours.text_white),
          )),
          width: 160.0.w,
          height: 40.0.w,
          margin: EdgeInsets.only(bottom: 1.0.w),
          decoration: const BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: LinearGradient(colors: [
              Colours.bg_ffe34d44,
              Colours.bg_ffff643f
            ]), // 红色到橙色的渐变背景
            borderRadius: BorderRadius.all(Radius.circular(25.0)), // 圆角边框
          ),
        ));
  }
}
