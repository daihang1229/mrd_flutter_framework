import 'dart:async';

import 'package:flutter/foundation.dart';

import 'event_bus.dart';
import 'events/event_definitions.dart';

/// 事件处理结果
enum EventHandlingResult {
  success,
  failure,
  ignored,
}

/// 事件处理器接口
typedef EventHandler = Future<EventHandlingResult> Function(BaseEvent event);

/// 事件调度器，管理特定类型事件的完整生命周期
class EventDispatcher {
  // 事件总线实例
  final EventBus _eventBus;
  
  // 事件处理器映射，按事件类型分组
  final Map<String, List<EventHandler>> _handlers = {};
  
  // 事件订阅
  final Map<String, StreamSubscription<BaseEvent>> _subscriptions = {};
  
  // 事件历史记录
  final List<BaseEvent> _eventHistory = [];
  
  // 最大历史记录数量
  final int _maxHistorySize;
  
  // 调试模式标志
  bool _debugMode = false;
  
  /// 构造函数
  EventDispatcher({
    EventBus? eventBus,
    int maxHistorySize = 100,
    bool debugMode = false,
  }) : _eventBus = eventBus ?? EventBus(),
       _maxHistorySize = maxHistorySize,
       _debugMode = debugMode;
  
  /// 设置调试模式
  set debugMode(bool value) {
    _debugMode = value;
    _eventBus.debugMode = value;
  }
  
  /// 获取调试模式状态
  bool get debugMode => _debugMode;
  
  /// 获取事件历史记录
  List<BaseEvent> get eventHistory => List.unmodifiable(_eventHistory);
  
  /// 注册事件处理器
  void registerHandler(String eventType, EventHandler handler) {
    if (_debugMode) {
      debugPrint('EventDispatcher: Registering handler for event type - $eventType');
    }
    
    if (!_handlers.containsKey(eventType)) {
      _handlers[eventType] = [];
      
      // 订阅事件总线中的事件
      _subscriptions[eventType] = _eventBus.subscribe(
        eventType,
        (event) => _handleEvent(event),
      );
    }
    
    _handlers[eventType]!.add(handler);
  }
  
  /// 注销事件处理器
  void unregisterHandler(String eventType, EventHandler handler) {
    if (!_handlers.containsKey(eventType)) {
      return;
    }
    
    _handlers[eventType]!.remove(handler);
    
    // 如果没有处理器了，取消订阅
    if (_handlers[eventType]!.isEmpty) {
      _subscriptions[eventType]?.cancel();
      _subscriptions.remove(eventType);
      _handlers.remove(eventType);
    }
  }
  
  /// 发布事件
  Future<void> dispatch(BaseEvent event) async {
    // 添加到历史记录
    _addToHistory(event);
    
    // 发布到事件总线
    _eventBus.publish(event);
    
    // 直接处理事件 todo 这里是否需要
    // await _handleEvent(event);
  }
  
  /// 处理事件
  Future<void> _handleEvent(BaseEvent event) async {
    if (!_handlers.containsKey(event.eventType)) {
      if (_debugMode) {
        debugPrint('EventDispatcher: No handlers registered for event type - ${event.eventType}');
      }
      return;
    }
    
    if (_debugMode) {
      debugPrint('EventDispatcher: Handling event - ${event.toString()}');
    }
    
    // 按优先级排序处理器
    final handlers = List<EventHandler>.from(_handlers[event.eventType]!);
    
    // 依次调用处理器
    for (final handler in handlers) {
      try {
        final result = await handler(event);
        
        if (_debugMode) {
          debugPrint('EventDispatcher: Handler result - $result for event - ${event.eventId}');
        }
      } catch (e, stackTrace) {
        debugPrint('EventDispatcher: Error handling event - ${event.eventId}');
        debugPrint('Error: $e');
        debugPrint('StackTrace: $stackTrace');
      }
    }
  }
  
  /// 添加事件到历史记录
  void _addToHistory(BaseEvent event) {
    _eventHistory.add(event);
    
    // 如果超过最大历史记录数量，移除最旧的记录
    if (_eventHistory.length > _maxHistorySize) {
      _eventHistory.removeAt(0);
    }
  }
  
  /// 清除历史记录
  void clearHistory() {
    _eventHistory.clear();
  }
  
  /// 获取特定类型的历史事件
  List<BaseEvent> getHistoryByType(String eventType) {
    return _eventHistory.where((event) => event.eventType == eventType).toList();
  }
  
  /// 获取特定来源的历史事件
  List<BaseEvent> getHistoryBySource(String source) {
    return _eventHistory.where((event) => event.source == source).toList();
  }
  
  /// 销毁调度器
  void dispose() {
    for (final subscription in _subscriptions.values) {
      subscription.cancel();
    }
    _subscriptions.clear();
    _handlers.clear();
    _eventHistory.clear();
  }
}