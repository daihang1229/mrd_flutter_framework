import 'dart:async';

import 'package:flutter/foundation.dart';

import 'event_bus.dart';
import 'event_dispatcher.dart';
import 'events/event_definitions.dart';

/// 事件管理器，作为应用程序中使用事件系统的主要入口点
class EventManager {
  // 单例实例
  static final EventManager _instance = EventManager._internal();
  
  // 工厂构造函数
  factory EventManager() => _instance;
  
  // 私有构造函数
  EventManager._internal();
  
  // 事件总线
  final EventBus _eventBus = EventBus();
  
  // 事件调度器
  late final EventDispatcher _dispatcher;
  
  // 是否已初始化
  bool _initialized = false;
  
  /// 初始化事件管理器
  void initialize({
    bool debugMode = false,
    int maxHistorySize = 100,
  }) {
    if (_initialized) {
      return;
    }
    
    _dispatcher = EventDispatcher(
      eventBus: _eventBus,
      maxHistorySize: maxHistorySize,
      debugMode: debugMode,
    );
    
    _initialized = true;
    
    if (debugMode) {
      debugPrint('EventManager: Initialized');
    }
  }
  
  /// 检查是否已初始化
  void _checkInitialized() {
    if (!_initialized) {
      throw StateError('EventManager has not been initialized. Call initialize() first.');
    }
  }
  
  /// 发布事件
  Future<void> publish(BaseEvent event) async {
    _checkInitialized();
    await _dispatcher.dispatch(event);
  }
  
  /// 注册事件处理器
  void registerHandler(String eventType, EventHandler handler) {
    _checkInitialized();
    _dispatcher.registerHandler(eventType, handler);
  }
  
  /// 注销事件处理器
  void unregisterHandler(String eventType, EventHandler handler) {
    _checkInitialized();
    _dispatcher.unregisterHandler(eventType, handler);
  }
  
  /// 订阅事件
  StreamSubscription<BaseEvent> subscribe(
    String eventType,
    void Function(BaseEvent event) onEvent,
  ) {
    _checkInitialized();
    return _eventBus.subscribe(eventType, onEvent);
  }
  
  /// 订阅所有事件
  StreamSubscription<BaseEvent> subscribeToAll(
    void Function(BaseEvent event) onEvent,
  ) {
    _checkInitialized();
    return _eventBus.subscribeToAll(onEvent);
  }
  
  /// 取消订阅
  void unsubscribe(StreamSubscription<BaseEvent> subscription) {
    _checkInitialized();
    _eventBus.unsubscribe(subscription);
  }
  
  /// 获取事件历史记录
  List<BaseEvent> getEventHistory() {
    _checkInitialized();
    return _dispatcher.eventHistory;
  }
  
  /// 获取特定类型的历史事件
  List<BaseEvent> getHistoryByType(String eventType) {
    _checkInitialized();
    return _dispatcher.getHistoryByType(eventType);
  }
  
  /// 获取特定来源的历史事件
  List<BaseEvent> getHistoryBySource(String source) {
    _checkInitialized();
    return _dispatcher.getHistoryBySource(source);
  }
  
  /// 清除历史记录
  void clearHistory() {
    _checkInitialized();
    _dispatcher.clearHistory();
  }
  
  /// 设置调试模式
  set debugMode(bool value) {
    _checkInitialized();
    _dispatcher.debugMode = value;
  }
  
  /// 获取调试模式状态
  bool get debugMode {
    _checkInitialized();
    return _dispatcher.debugMode;
  }
  
  /// 销毁事件管理器
  void dispose() {
    if (!_initialized) {
      return;
    }
    
    _dispatcher.dispose();
    _initialized = false;
  }
}