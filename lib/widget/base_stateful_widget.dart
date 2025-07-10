///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/base_stateful_widget.dart
/// Description: 基础有状态组件，提供统一的系统UI样式设置
///
part of '../mrd_flutter_framworks.dart';

/// BaseStateFulWidget - 基础有状态组件
///
/// 提供统一的系统UI样式设置，主要用于:
/// - 设置状态栏透明
/// - 设置状态栏亮度
/// - 包装子组件应用统一样式
///
/// 使用场景:
/// - 需要自定义系统UI样式的页面
/// - 需要统一应用样式的组件
class BaseStateFulWidget extends StatefulWidget {
  /// 需要应用系统UI样式的子组件
  Widget child;

  /// 构造函数
  ///
  /// 参数:
  /// - child: 需要应用系统UI样式的子组件
  /// - key: 可选的组件标识符
  BaseStateFulWidget(this.child, {super.key});

  @override
  _BaseStateFulWidgetState createState() => _BaseStateFulWidgetState();
}

/// _BaseStateFulWidgetState - BaseStateFulWidget的状态类
///
/// 负责管理系统UI样式并应用到子组件
class _BaseStateFulWidgetState extends State<BaseStateFulWidget> {
  /// 系统UI样式配置
  late SystemUiOverlayStyle _systemUiOverlayStyle;

  /// 初始化状态
  ///
  /// 设置系统UI样式:
  /// - 透明状态栏
  /// - 亮色状态栏内容
  @override
  void initState() {
    super.initState();
    _systemUiOverlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
    );
  }

  /// 构建组件
  ///
  /// 使用AnnotatedRegion应用系统UI样式到子组件
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 应用了系统UI样式的子组件
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        child: widget.child, value: _systemUiOverlayStyle);
  }
}
