import 'package:event_bus/event_bus.dart';

/// EventBusUtil - 事件总线工具类
///
/// 基于第三方event_bus库实现的事件总线工具类，采用单例模式。
/// 提供应用内组件间的事件通信机制，用于解耦不同模块间的通信。
///
/// 核心功能：
/// - 提供全局唯一的EventBus实例
/// - 支持同步事件分发
/// - 实现发布-订阅模式的事件通信
///
/// 使用示例：
/// ```dart
/// // 获取EventBus实例
/// var eventBus = EventBusUtil.getInstance();
///
/// // 订阅事件
/// var subscription = eventBus.on<MyEvent>().listen((event) {
///   print('收到事件: ${event.message}');
/// });
///
/// // 发布事件
/// eventBus.fire(MyEvent('这是一个事件消息'));
///
/// // 取消订阅
/// subscription.cancel();
/// ```
class EventBusUtil {
  /// 私有构造函数，防止外部实例化
  EventBusUtil._();

  /// 单例实例
  static EventBus? _instance;

  /// 获取EventBus单例实例
  ///
  /// 如果实例不存在则创建新实例，使用同步模式(sync: true)
  /// 同步模式下，事件会在发布的同一线程中同步分发给所有监听器
  ///
  /// 返回值:
  /// - EventBus 全局唯一的事件总线实例
  static EventBus getInstance() {
    _instance ??= EventBus(sync: true);
    return _instance!;
  }
}
