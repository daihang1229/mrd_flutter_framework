import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// SafeState - 安全状态基类
///
/// 提供一个安全的State基类，用于避免在State已dispose后调用setState导致的异常
/// 在Flutter应用中，常见的问题是在异步操作完成后调用setState，但此时组件可能已被销毁
/// 本类通过跟踪组件的销毁状态，提供安全的setState调用方式
///
/// 泛型参数:
/// - T: 组件类型，必须是StatefulWidget的子类
///
/// 使用示例:
/// ```dart
/// class MyWidgetState extends SafeState<MyWidget> {
///   void loadData() async {
///     final result = await fetchData();
///     safeSetState(() {
///       // 更新状态...
///     });
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     // 构建UI...
///   }
/// }
/// ```
abstract class SafeState<T extends StatefulWidget> extends State<T> {
  /// 标记State是否已被销毁
  bool _disposed = false;

  /// 释放资源
  ///
  /// 重写dispose方法，在调用父类dispose前标记状态为已销毁
  /// 这确保了在组件销毁后不会再调用setState
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
    CommonChannel.destroyPage(getPageName());
  }


  String getPageName() {
    return runtimeType.toString();
  }

  @override
  void initState() {
    super.initState();
    CommonChannel.createPage(getPageName());
  }

  /// 安全地调用setState
  ///
  /// 在调用setState前检查组件是否已被销毁或卸载
  /// 只有当组件仍然挂载且未被销毁时，才会执行状态更新
  ///
  /// 参数:
  /// - fn: VoidCallback 状态更新函数
  ///
  /// 使用场景:
  /// - 异步操作完成后更新UI
  /// - 延迟执行的状态更新
  /// - 事件监听器中的状态更新
  void safeSetState(VoidCallback fn) {
    if (!_disposed && mounted) {
      setState(fn);
    }
  }
}
