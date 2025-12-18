
import 'package:flutter/foundation.dart';

import '../event_manager.dart';
import '../events/event_definitions.dart';
import '../handlers/map_event_handler.dart';
import '../handlers/task_event_handler.dart';


/// 通信示例类，展示如何使用事件系统进行跨仓库通信
class CommunicationExample {
  // 事件管理器
  late final EventManager _eventManager;

  // 地图事件处理器
  late final MapEventHandler _mapEventHandler;
  
  // 任务事件处理器
  late final TaskEventHandler _taskEventHandler;
  
  // 调试模式标志
  bool _debugMode = false;
  
  /// 构造函数
  CommunicationExample({
    bool debugMode = false,
  }) : _debugMode = debugMode {
    _initialize();
  }
  
  /// 初始化
  void _initialize() {
    // 初始化事件管理器
    _eventManager = EventManager();
    _eventManager.initialize(debugMode: _debugMode);

    // 初始化事件处理器
    _mapEventHandler = MapEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    _taskEventHandler = TaskEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Initialized');
    }
  }

  
  /// 发送位置更新事件到 map_task_mode
  Future<void> sendLocationUpdate({
    required double latitude,
    required double longitude,
    double? accuracy,
    double? heading,
    double? speed,
  }) async {
    final event = EventFactory.createMapLocationChangedEvent(
      source: EventSources.individualDriver,
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
      heading: heading,
      speed: speed,
    );
    
    await _eventManager.publish(event);
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Sent location update event - ${event.toString()}');
    }
  }
  

  
  /// 发送自定义事件到 map_task_mode
  Future<void> sendCustomEvent({
    required String eventType,
    required Map<String, dynamic> data,
    EventPriority priority = EventPriority.normal,
  }) async {
    final event = EventFactory.createGenericEvent(
      eventType: eventType,
      source: EventSources.individualDriver,
      data: data,
      priority: priority,
    );
    
    await _eventManager.publish(event);
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Sent custom event - ${event.toString()}');
    }
  }
  
  /// 销毁示例
  void dispose() {
    _mapEventHandler.dispose();
    _taskEventHandler.dispose();
    _eventManager.dispose();
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Disposed');
    }
  }
}