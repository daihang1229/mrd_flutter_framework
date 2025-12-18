import 'package:flutter/foundation.dart';


import 'event_coordinator.dart';
import 'event_manager.dart';
import 'handlers/common_event_handler.dart';
import 'handlers/common_flexible_event_handler.dart';
import 'handlers/map_event_handler.dart';
import 'handlers/task_event_handler.dart';

/// 通信初始化器，用于在应用程序启动时初始化通信架构
class CommunicationInitializer {
  // 单例实例
  static final CommunicationInitializer _instance = CommunicationInitializer._internal();
  
  // 工厂构造函数
  factory CommunicationInitializer() => _instance;
  
  // 私有构造函数
  CommunicationInitializer._internal();
  
  // 事件管理器
  late final EventManager _eventManager;
  
  // 事件协调器
  late final EventCoordinator _eventCoordinator;
  
  // 地图事件处理器
  late final MapEventHandler _mapEventHandler;
  
  // 任务事件处理器
  late final TaskEventHandler _taskEventHandler;

  late final CommonEventHandler _commonEventHandler;

  late final CommonFlexibleEventHandler _commonFlexibleEventHandler;

  // 是否已初始化
  bool _initialized = false;
  
  // 调试模式标志
  bool _debugMode = false;
  
  /// 获取事件管理器实例
  EventManager get eventManager {
    _checkInitialized();
    return _eventManager;
  }
  
  /// 获取事件协调器实例
  EventCoordinator get eventCoordinator {
    _checkInitialized();
    return _eventCoordinator;
  }
  
  /// 获取地图事件处理器实例
  MapEventHandler get mapEventHandler {
    _checkInitialized();
    return _mapEventHandler;
  }
  
  /// 获取任务事件处理器实例
  TaskEventHandler get taskEventHandler {
    _checkInitialized();
    return _taskEventHandler;
  }
  
  /// 检查是否已初始化
  void _checkInitialized() {
    if (!_initialized) {
      throw StateError('CommunicationInitializer has not been initialized. Call initialize() first.');
    }
  }
  
  /// 初始化通信架构
  void initialize({
    bool debugMode = false,
    int maxHistorySize = 100,
  }) {
    if (_initialized) {
      return;
    }
    
    _debugMode = debugMode;
    
    // 初始化事件管理器
    _eventManager = EventManager();
    _eventManager.initialize(
      debugMode: _debugMode,
      maxHistorySize: maxHistorySize,
    );
    
    // 初始化事件协调器
    _eventCoordinator = EventCoordinator(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    // 初始化事件处理器
    _mapEventHandler = MapEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    _taskEventHandler = TaskEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );

    _commonEventHandler = CommonEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    _commonFlexibleEventHandler = CommonFlexibleEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    _initialized = true;
    
    if (_debugMode) {
      debugPrint('CommunicationInitializer: Initialized');
    }
  }
  
  /// 销毁通信架构
  void dispose() {
    if (!_initialized) {
      return;
    }
    
    _mapEventHandler.dispose();
    _taskEventHandler.dispose();
    _eventCoordinator.dispose();
    _eventManager.dispose();
    _commonEventHandler.dispose();
    _commonFlexibleEventHandler.dispose();
    
    _initialized = false;
    
    if (_debugMode) {
      debugPrint('CommunicationInitializer: Disposed');
    }
  }
}