import 'dart:async';

import 'package:flutter/foundation.dart';

import 'events/event_definitions.dart';

/// 事件总线，负责事件的发布和订阅
class EventBus {
  // 单例实例
  static final EventBus _instance = EventBus._internal();
  
  // 工厂构造函数
  factory EventBus() => _instance;
  
  // 私有构造函数
  EventBus._internal();
  
  // 事件流控制器，按事件类型分组
  final Map<String, StreamController<BaseEvent>> _controllers = {};
  
  // 调试模式标志
  bool _debugMode = false;
  
  /// 设置调试模式
  set debugMode(bool value) {
    _debugMode = value;
  }
  
  /// 获取调试模式状态
  bool get debugMode => _debugMode;
  
  /// 获取指定事件类型的流控制器，如果不存在则创建
  StreamController<BaseEvent> _getController(String eventType) {
    if (!_controllers.containsKey(eventType)) {
      _controllers[eventType] = StreamController<BaseEvent>.broadcast();
    }
    return _controllers[eventType]!;
  }
  
  /// 发布事件
  void publish(BaseEvent event) {
    if (_debugMode) {
      debugPrint('EventBus: Publishing event - ${event.toString()}');
    }
    
    // 发布到特定事件类型的流
    if (_controllers.containsKey(event.eventType)) {
      _controllers[event.eventType]!.add(event);
    }
    
    // 同时发布到通配符流，用于监听所有事件
    if (_controllers.containsKey('*')) {
      _controllers['*']!.add(event);
    }
  }
  
  /// 订阅特定类型的事件
  StreamSubscription<BaseEvent> subscribe(
    String eventType,
    void Function(BaseEvent event) onEvent,
  ) {
    if (_debugMode) {
      debugPrint('EventBus: Subscribing to event type - $eventType');
    }
    
    final controller = _getController(eventType);
    return controller.stream.listen(onEvent);
  }
  
  /// 订阅所有事件
  StreamSubscription<BaseEvent> subscribeToAll(
    void Function(BaseEvent event) onEvent,
  ) {
    if (_debugMode) {
      debugPrint('EventBus: Subscribing to all events');
    }
    
    final controller = _getController('*');
    return controller.stream.listen(onEvent);
  }
  
  /// 取消订阅
  void unsubscribe(StreamSubscription<BaseEvent> subscription) {
    subscription.cancel();
  }
  
  /// 销毁事件总线
  void dispose() {
    for (final controller in _controllers.values) {
      controller.close();
    }
    _controllers.clear();
  }
}