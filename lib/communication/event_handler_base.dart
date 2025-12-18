import 'dart:async';

import 'package:flutter/foundation.dart';

import 'event_dispatcher.dart';
import 'event_manager.dart';
import 'events/event_definitions.dart';

/// 事件处理器基类，用于简化事件处理器的实现
abstract class EventHandlerBase {
  // 事件管理器
  final EventManager _eventManager;
  
  // 已注册的事件类型
  final Set<String> _registeredEventTypes = {};
  
  // 调试模式标志
  bool _debugMode = false;
  
  /// 构造函数
  EventHandlerBase({
    EventManager? eventManager,
    bool debugMode = false,
  }) : _eventManager = eventManager ?? EventManager(),
       _debugMode = debugMode {
    // 注册事件处理器
    registerEventHandlers();
  }
  
  /// 设置调试模式
  set debugMode(bool value) {
    _debugMode = value;
  }
  
  /// 获取调试模式状态
  bool get debugMode => _debugMode;
  
  /// 注册事件处理器，子类必须实现此方法
  void registerEventHandlers();
  
  /// 注册事件处理器
  void registerHandler(String eventType) {
    if (_registeredEventTypes.contains(eventType)) {
      return;
    }
    
    _eventManager.registerHandler(eventType, handleEvent);
    _registeredEventTypes.add(eventType);
    
    if (_debugMode) {
      debugPrint('${runtimeType.toString()}: Registered handler for event type - $eventType');
    }
  }
  
  /// 注销事件处理器
  void unregisterHandler(String eventType) {
    if (!_registeredEventTypes.contains(eventType)) {
      return;
    }
    
    _eventManager.unregisterHandler(eventType, handleEvent);
    _registeredEventTypes.remove(eventType);
    
    if (_debugMode) {
      debugPrint('${runtimeType.toString()}: Unregistered handler for event type - $eventType');
    }
  }
  
  /// 注销所有事件处理器
  void unregisterAllHandlers() {
    for (final eventType in _registeredEventTypes.toList()) {
      unregisterHandler(eventType);
    }
  }
  
  /// 处理事件，子类必须实现此方法
  Future<EventHandlingResult> handleEvent(BaseEvent event);
  
  /// 发布事件
  Future<void> publishEvent(BaseEvent event) async {
    await _eventManager.publish(event);
  }
  
  /// 销毁处理器
  void dispose() {
    unregisterAllHandlers();
  }
}