///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/event_bus_util.dart
/// Description: 事件总线工具类，提供全局事件总线实例
///
import 'package:event_bus/event_bus.dart';

/// EventBusUtil - 事件总线工具类
///
/// 提供全局单例的EventBus实例，用于应用内的事件发布和订阅
/// 采用单例模式实现，确保全局唯一的事件总线实例
///
/// 核心功能:
/// - 提供全局EventBus单例实例
/// - 支持同步事件分发
///
/// 使用场景:
/// - 组件间通信
/// - 跨页面数据传递
/// - 解耦业务逻辑
/// - 状态变更通知
///
/// 使用示例:
/// ```dart
/// // 发布事件
/// EventBusUtil.getInstance().fire(MyEvent());
///
/// // 订阅事件
/// EventBusUtil.getInstance().on<MyEvent>().listen((event) {
///   // 处理事件
/// });
/// ```
class EventBusUtil {
  /// 私有构造函数，防止外部创建实例
  EventBusUtil._();

  /// 单例实例
  static EventBus? _instance;

  /// 获取EventBus单例实例
  ///
  /// 如果实例不存在，则创建一个新的同步事件总线实例
  /// 同步事件总线确保事件在发布后立即分发给订阅者
  ///
  /// 返回值:
  /// - EventBus 全局事件总线实例
  static EventBus getInstance() {
    _instance ??= EventBus(sync: true);
    return _instance!;
  }

  /// 重置EventBus实例（用于软重启时清理所有监听器）
  ///
  /// 销毁当前EventBus实例并置空，下次调用getInstance()时会自动创建新实例
  /// 调用后所有已注册的监听器将不再收到事件
  static void reset() {
    _instance?.destroy();
    _instance = null;
  }
}
