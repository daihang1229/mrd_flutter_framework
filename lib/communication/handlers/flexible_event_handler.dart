import 'package:flutter/foundation.dart';

import '../event_dispatcher.dart';
import '../event_handler_base.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';

/// 灵活事件处理器
/// 
/// 允许在多处注册同一事件类型的处理逻辑，并在每个使用处自定义处理逻辑
/// 同时支持处理公共事件和自定义事件
/// 需要实现
abstract class FlexibleEventHandler extends EventHandlerBase {
  // 事件处理回调映射
  final Map<String, List<Future<EventHandlingResult> Function(BaseEvent)>> _eventCallbacks = {};
  
  // 公共事件类型集合
  final Set<String> _commonEventTypes = {};
  
  /// 构造函数
  FlexibleEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  /// 注册公共事件类型
  /// 
  /// 公共事件将在 handleCommonEvent 方法中处理，而不是通过回调函数
  /// [eventType] 事件类型
  void registerCommonEventType(String eventType) {
    if (!_commonEventTypes.contains(eventType)) {
      registerHandler(eventType);
    }
    
    _commonEventTypes.add(eventType);
    
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Registered common event type - $eventType');
    }
  }
  
  /// 注销公共事件类型
  /// 
  /// [eventType] 事件类型
  void unregisterCommonEventType(String eventType) {
    if (!_commonEventTypes.contains(eventType)) {
      return;
    }
    
    _commonEventTypes.remove(eventType);
    
    // 如果该事件类型没有回调函数，则完全注销
    if (!_eventCallbacks.containsKey(eventType) || (_eventCallbacks[eventType]?.isEmpty ?? true)) {
      unregisterHandler(eventType);
    }
    
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Unregistered common event type - $eventType');
    }
  }
  
  /// 注册事件处理器并提供回调函数
  /// 
  /// [eventType] 事件类型
  /// [callback] 处理回调函数
  void registerEventHandlerWithCallback(
    String eventType,
    Future<EventHandlingResult> Function(BaseEvent) callback,
  ) {
    // 如果事件类型尚未注册，则注册事件处理器
    if (!_eventCallbacks.containsKey(eventType)) {
      registerHandler(eventType);
    }
    
    // 添加回调函数
    _eventCallbacks.putIfAbsent(eventType, () => []).add(callback);
    
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Registered callback for event type - $eventType');
    }
  }
  
  /// 注销事件处理器的特定回调函数
  /// 
  /// [eventType] 事件类型
  /// [callback] 要注销的回调函数
  void unregisterEventHandlerCallback(
    String eventType,
    Future<EventHandlingResult> Function(BaseEvent) callback,
  ) {
    // 如果事件类型不存在，则直接返回
    if (!_eventCallbacks.containsKey(eventType)) {
      return;
    }
    
    // 移除回调函数
    _eventCallbacks[eventType]?.remove(callback);
    
    // 如果没有回调函数了，并且不是公共事件类型，则注销事件处理器
    if ((_eventCallbacks[eventType]?.isEmpty ?? true) && !_commonEventTypes.contains(eventType)) {
      unregisterHandler(eventType);
      _eventCallbacks.remove(eventType);
    }
    
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Unregistered callback for event type - $eventType');
    }
  }
  
  /// 注销事件类型的所有回调函数
  /// 
  /// [eventType] 事件类型
  void unregisterAllEventHandlerCallbacks(String eventType) {
    // 如果事件类型不存在，则直接返回
    if (!_eventCallbacks.containsKey(eventType)) {
      return;
    }
    
    // 移除所有回调函数
    _eventCallbacks.remove(eventType);
    
    // 如果不是公共事件类型，则注销事件处理器
    if (!_commonEventTypes.contains(eventType)) {
      unregisterHandler(eventType);
    }
    
    if (debugMode) {
      debugPrint('${runtimeType.toString()}: Unregistered all callbacks for event type - $eventType');
    }
  }
  /// 处理公共事件
  ///
  /// 子类应该重写此方法来处理公共事件
  /// [event] 要处理的事件
  /// 返回事件处理结果
  Future<EventHandlingResult> handleCommonEvent(BaseEvent event);
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    final eventType = event.eventType;
    final isCommonEvent = _commonEventTypes.contains(eventType);
    final hasCallbacks = _eventCallbacks.containsKey(eventType) && (_eventCallbacks[eventType]?.isNotEmpty ?? false);
    
    // 处理结果列表
    final results = <EventHandlingResult>[];
    
    // 如果是公共事件，则调用公共事件处理方法
    if (isCommonEvent) {
      try {
        final result = await handleCommonEvent(event);
        results.add(result);
        
        if (debugMode && result != EventHandlingResult.ignored) {
          debugPrint('${runtimeType.toString()}: Common event handled - ${event.eventType}, result: $result');
        }
      } catch (e) {
        if (debugMode) {
          debugPrint('${runtimeType.toString()}: Error handling common event - $e');
        }
        results.add(EventHandlingResult.failure);
      }
    }
    
    // 如果有回调函数，则调用所有回调函数
    if (hasCallbacks) {
      final callbacks = _eventCallbacks[eventType]!;
      
      for (final callback in callbacks) {
        try {
          final result = await callback(event);
          results.add(result);
        } catch (e) {
          if (debugMode) {
            debugPrint('${runtimeType.toString()}: Error handling event with callback - $e');
          }
          results.add(EventHandlingResult.failure);
        }
      }
    }
    
    // 如果没有处理器或回调函数，则忽略事件
    if (results.isEmpty) {
      return EventHandlingResult.ignored;
    }
    
    // 如果所有处理结果都成功，则返回成功
    if (results.every((result) => result == EventHandlingResult.success)) {
      return EventHandlingResult.success;
    }
    
    // 如果至少有一个处理结果成功，则返回部分成功
    if (results.any((result) => result == EventHandlingResult.success)) {
      // return EventHandlingResult.partialSuccess;
    }
    
    // 如果所有处理结果都失败，则返回失败
    return EventHandlingResult.failure;
  }
  
  @override
  void dispose() {
    // 清空回调函数映射
    _eventCallbacks.clear();
    
    // 清空公共事件类型集合
    _commonEventTypes.clear();
    
    // 调用父类的 dispose 方法
    super.dispose();
  }
}