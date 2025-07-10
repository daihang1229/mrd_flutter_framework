///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-30 10:23:00
/// FilePath: /mrd_flutter_framworks/lib/widget/base_state.dart
/// Description: 基础状态类，提供页面生命周期管理和日志记录功能
///
part of '../mrd_flutter_framworks.dart';

/// BaseState - 基础状态类
///
/// 为StatefulWidget提供基础的状态管理功能，包括:
/// - 页面生命周期的日志记录
/// - 页面访问统计
/// - 安全的setState调用
/// - 页面导航状态管理
///
/// 使用场景:
/// - 作为应用中StatefulWidget的基础状态类
/// - 需要统一管理页面生命周期的场景
/// - 需要页面访问统计的场景
abstract class BaseState<T extends StatefulWidget> extends State<T> {
  /// 组件销毁时调用
  ///
  /// 重写父类方法，添加以下功能:
  /// - 更新导航状态记录
  /// - 记录页面退出日志
  /// - 发送页面结束埋点
  ///
  /// 当页面被销毁时自动调用此方法
  @override
  void dispose() {
    super.dispose();
    String runtimeType = widget.runtimeType.toString();
    NavigatorUtil.navigatorMap[widget.toString()] = false;
    logI("退出 $runtimeType", needCallInfo: false);
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  /// 组件初始化时调用
  ///
  /// 重写父类方法，添加以下功能:
  /// - 更新导航状态记录
  /// - 记录页面进入日志
  /// - 发送页面开始埋点
  ///
  /// 当页面被创建时自动调用此方法
  @override
  void initState() {
    super.initState();
    String runtimeType = widget.runtimeType.toString();
    NavigatorUtil.navigatorMap[widget.toString()] = true;
    logI("进入 $runtimeType", needCallInfo: false);
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  /// 安全的状态更新方法
  ///
  /// 重写父类方法，添加安全检查:
  /// - 检查组件是否已挂载，防止内存泄漏
  /// - 避免在组件销毁后调用setState导致的异常
  ///
  /// 参数:
  /// - f: 状态更新函数
  @override
  void setState(f) {
    if (!mounted) return;
    super.setState(() {
      f();
    });
  }
}

/// BaseStateWithLifecycle - 支持生命周期管理的基础状态类
///
/// 扩展自StateWithLifecycle，提供更丰富的生命周期管理功能，包括:
/// - 页面生命周期的日志记录
/// - 页面访问统计
/// - 安全的setState调用
/// - 页面导航状态管理
/// - 生命周期事件监听
///
/// 使用场景:
/// - 需要监听应用生命周期事件的页面
/// - 需要在前后台切换时执行特定逻辑的场景
/// - 需要统一管理页面生命周期的场景
abstract class BaseStateWithLifecycle<T extends StatefulWidget>
    extends StateWithLifecycle<T> {
  /// 组件销毁时调用
  ///
  /// 重写父类方法，添加以下功能:
  /// - 更新导航状态记录
  /// - 记录页面退出日志
  /// - 发送页面结束埋点
  ///
  /// 当页面被销毁时自动调用此方法
  @override
  void dispose() {
    super.dispose();
    String runtimeType = widget.runtimeType.toString();
    NavigatorUtil.navigatorMap[widget.toString()] = false;
    logI("退出 $runtimeType", needCallInfo: false);

    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  /// 组件初始化时调用
  ///
  /// 重写父类方法，添加以下功能:
  /// - 更新导航状态记录
  /// - 记录页面进入日志
  /// - 发送页面开始埋点
  ///
  /// 当页面被创建时自动调用此方法
  @override
  void initState() {
    super.initState();
    String runtimeType = widget.runtimeType.toString();
    NavigatorUtil.navigatorMap[widget.toString()] = true;
    logI("进入 $runtimeType", needCallInfo: false);
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  /// 安全的状态更新方法
  ///
  /// 重写父类方法，添加安全检查:
  /// - 检查组件是否已挂载，防止内存泄漏
  /// - 避免在组件销毁后调用setState导致的异常
  ///
  /// 参数:
  /// - f: 状态更新函数
  @override
  void setState(f) {
    if (!mounted) return;
    super.setState(() {
      f();
    });
  }
}
