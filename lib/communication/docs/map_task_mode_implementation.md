# map_task_mode 仓库中的通信架构实现

本文档提供了在 map_task_mode 仓库中实现通信架构的指南。

## 文件结构

在 map_task_mode 仓库中，需要创建以下文件结构：

```
lib/
  communication/
    events/
      event_definitions.dart      # 事件定义，与 individual_driver 保持一致
    event_bus.dart                # 事件总线实现
    event_dispatcher.dart         # 事件调度器实现
    event_manager.dart            # 事件管理器实现
    event_handler_base.dart       # 事件处理器基类
    event_coordinator.dart        # 事件协调器实现
    event_listener.dart           # 事件监听器实现
    handlers/
      individual_driver_event_handler.dart  # 处理来自 individual_driver 的事件
    examples/
      communication_example.dart  # 使用示例
```

## 事件定义

在 map_task_mode 仓库中，需要实现与 individual_driver 完全一致的事件定义：

```dart
// lib/communication/events/event_definitions.dart

import 'package:flutter/foundation.dart';

/// 基础事件接口
abstract class BaseEvent {
  /// 事件唯一标识符
  String get eventId;
  
  /// 事件类型
  String get eventType;
  
  /// 事件发生时间
  DateTime get timestamp;
  
  /// 事件来源
  String get source;
  
  /// 事件数据
  Map<String, dynamic> get data;
  
  /// 事件优先级
  EventPriority get priority;
}

/// 事件优先级枚举
enum EventPriority {
  low,
  normal,
  high,
  critical
}

/// 通用事件实现
class GenericEvent implements BaseEvent {
  @override
  final String eventId;
  
  @override
  final String eventType;
  
  @override
  final DateTime timestamp;
  
  @override
  final String source;
  
  @override
  final Map<String, dynamic> data;
  
  @override
  final EventPriority priority;
  
  GenericEvent({
    required this.eventId,
    required this.eventType,
    required this.source,
    required this.data,
    DateTime? timestamp,
    this.priority = EventPriority.normal,
  }) : timestamp = timestamp ?? DateTime.now();
  
  /// 创建事件的副本，可以修改部分属性
  GenericEvent copyWith({
    String? eventId,
    String? eventType,
    DateTime? timestamp,
    String? source,
    Map<String, dynamic>? data,
    EventPriority? priority,
  }) {
    return GenericEvent(
      eventId: eventId ?? this.eventId,
      eventType: eventType ?? this.eventType,
      timestamp: timestamp ?? this.timestamp,
      source: source ?? this.source,
      data: data ?? Map.from(this.data),
      priority: priority ?? this.priority,
    );
  }
  
  @override
  String toString() {
    return 'GenericEvent{eventId: $eventId, eventType: $eventType, timestamp: $timestamp, '
           'source: $source, data: $data, priority: $priority}';
  }
}

/// 事件类型定义
class EventTypes {
  // 地图相关事件
  static const String mapLocationChanged = 'map.location.changed';
  static const String mapMarkerSelected = 'map.marker.selected';
  static const String mapRouteCalculated = 'map.route.calculated';
  
  // 任务相关事件
  static const String taskCreated = 'task.created';
  static const String taskUpdated = 'task.updated';
  static const String taskCompleted = 'task.completed';
  static const String taskCancelled = 'task.cancelled';
  
  // 用户相关事件
  static const String userLocationChanged = 'user.location.changed';
  static const String userStatusChanged = 'user.status.changed';
  
  // 系统相关事件
  static const String systemError = 'system.error';
  static const String systemNotification = 'system.notification';
  
  // 自定义事件类型前缀
  static const String customPrefix = 'custom.';
  
  /// 创建自定义事件类型
  static String custom(String name) => '$customPrefix$name';
}

/// 事件源定义
class EventSources {
  static const String individualDriver = 'individual_driver';
  static const String mapTaskMode = 'map_task_mode';
  static const String system = 'system';
}

/// 事件工厂，用于创建标准化的事件
class EventFactory {
  /// 创建地图位置变更事件
  static GenericEvent createMapLocationChangedEvent({
    required String source,
    required double latitude,
    required double longitude,
    double? accuracy,
    double? heading,
    double? speed,
    Map<String, dynamic>? additionalData,
  }) {
    final data = <String, dynamic>{
      'latitude': latitude,
      'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
    };
    
    if (additionalData != null) {
      data.addAll(additionalData);
    }
    
    return GenericEvent(
      eventId: '${EventTypes.mapLocationChanged}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.mapLocationChanged,
      source: source,
      data: data,
    );
  }
  
  /// 创建任务更新事件
  static GenericEvent createTaskUpdatedEvent({
    required String source,
    required String taskId,
    required Map<String, dynamic> taskData,
    EventPriority priority = EventPriority.normal,
  }) {
    return GenericEvent(
      eventId: '${EventTypes.taskUpdated}_${taskId}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.taskUpdated,
      source: source,
      data: {
        'taskId': taskId,
        'taskData': taskData,
      },
      priority: priority,
    );
  }
  
  /// 创建通用事件
  static GenericEvent createGenericEvent({
    required String eventType,
    required String source,
    required Map<String, dynamic> data,
    EventPriority priority = EventPriority.normal,
  }) {
    return GenericEvent(
      eventId: '${eventType}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: eventType,
      source: source,
      data: data,
      priority: priority,
    );
  }
}
```

## 处理来自 individual_driver 的事件

在 map_task_mode 仓库中，需要实现一个事件处理器，用于处理来自 individual_driver 的事件：

```dart
// lib/communication/handlers/individual_driver_event_handler.dart

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:map_task_mode/communication/event_dispatcher.dart';
import 'package:map_task_mode/communication/event_handler_base.dart';
import 'package:map_task_mode/communication/event_manager.dart';
import 'package:map_task_mode/communication/events/event_definitions.dart';

/// 处理来自 individual_driver 的事件
class IndividualDriverEventHandler extends EventHandlerBase {
  /// 构造函数
  IndividualDriverEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册需要处理的事件类型
    registerHandler(EventTypes.userLocationChanged);
    registerHandler(EventTypes.taskUpdated);
    registerHandler(EventTypes.taskCompleted);
    registerHandler(EventTypes.taskCancelled);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('IndividualDriverEventHandler: Handling event - ${event.toString()}');
    }
    
    // 只处理来自 individual_driver 的事件
    if (event.source != EventSources.individualDriver) {
      return EventHandlingResult.ignored;
    }
    
    switch (event.eventType) {
      case EventTypes.userLocationChanged:
        return _handleUserLocationChanged(event);
      case EventTypes.taskUpdated:
        return _handleTaskUpdated(event);
      case EventTypes.taskCompleted:
        return _handleTaskCompleted(event);
      case EventTypes.taskCancelled:
        return _handleTaskCancelled(event);
      default:
        if (debugMode) {
          debugPrint('IndividualDriverEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 处理用户位置变更事件
  Future<EventHandlingResult> _handleUserLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 在这里处理用户位置变更逻辑
      // 例如：更新地图位置、计算路线等
      
      if (debugMode) {
        debugPrint('IndividualDriverEventHandler: User location changed to ($latitude, $longitude)');
      }
      
      // 如果需要，可以发布响应事件
      final responseEvent = EventFactory.createGenericEvent(
        eventType: 'response.locationUpdated',
        source: EventSources.mapTaskMode,
        data: {
          'success': true,
          'message': 'Location updated successfully',
        },
      );
      
      await publishEvent(responseEvent);
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('IndividualDriverEventHandler: Error handling user location changed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  /// 处理任务更新事件
  Future<EventHandlingResult> _handleTaskUpdated(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'];
      final taskData = event.data['taskData'];
      
      // 在这里处理任务更新逻辑
      // 例如：更新任务状态、刷新UI等
      
      if (debugMode) {
        debugPrint('IndividualDriverEventHandler: Task updated - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('IndividualDriverEventHandler: Error handling task updated event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  /// 处理任务完成事件
  Future<EventHandlingResult> _handleTaskCompleted(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'];
      
      // 在这里处理任务完成逻辑
      // 例如：更新任务状态、显示完成提示等
      
      if (debugMode) {
        debugPrint('IndividualDriverEventHandler: Task completed - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('IndividualDriverEventHandler: Error handling task completed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  /// 处理任务取消事件
  Future<EventHandlingResult> _handleTaskCancelled(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'];
      final reason = event.data['reason'];
      
      // 在这里处理任务取消逻辑
      // 例如：更新任务状态、显示取消原因等
      
      if (debugMode) {
        debugPrint('IndividualDriverEventHandler: Task cancelled - $taskId, reason: $reason');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('IndividualDriverEventHandler: Error handling task cancelled event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
}
```

## 使用示例

在 map_task_mode 仓库中，可以这样使用通信架构：

```dart
// lib/communication/examples/communication_example.dart

import 'package:flutter/foundation.dart';
import 'package:map_task_mode/communication/event_listener.dart';
import 'package:map_task_mode/communication/event_manager.dart';
import 'package:map_task_mode/communication/events/event_definitions.dart';
import 'package:map_task_mode/communication/handlers/individual_driver_event_handler.dart';

/// 通信示例类，展示如何在 map_task_mode 中使用事件系统
class CommunicationExample {
  // 事件管理器
  late final EventManager _eventManager;
  
  // 事件监听器
  late final EventListener _eventListener;
  
  // 事件处理器
  late final IndividualDriverEventHandler _individualDriverEventHandler;
  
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
    
    // 初始化事件监听器
    _eventListener = EventListener(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    // 初始化事件处理器
    _individualDriverEventHandler = IndividualDriverEventHandler(
      eventManager: _eventManager,
      debugMode: _debugMode,
    );
    
    // 设置事件监听
    _setupEventListeners();
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Initialized');
    }
  }
  
  /// 设置事件监听
  void _setupEventListeners() {
    // 监听来自 individual_driver 的事件
    _eventListener.listenToSource(
      EventSources.individualDriver,
      (event) {
        if (_debugMode) {
          debugPrint('CommunicationExample: Received event from individual_driver - ${event.toString()}');
        }
        
        // 在这里处理来自 individual_driver 的事件
        // 例如：更新 UI、触发其他操作等
      },
    );
  }
  
  /// 发送地图位置更新事件到 individual_driver
  Future<void> sendMapLocationUpdate({
    required double latitude,
    required double longitude,
    double? accuracy,
    double? heading,
    double? speed,
  }) async {
    final event = EventFactory.createMapLocationChangedEvent(
      source: EventSources.mapTaskMode,
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
      heading: heading,
      speed: speed,
    );
    
    await _eventManager.publish(event);
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Sent map location update event - ${event.toString()}');
    }
  }
  
  /// 发送路线计算事件到 individual_driver
  Future<void> sendRouteCalculated({
    required Map<String, dynamic> startPoint,
    required Map<String, dynamic> endPoint,
    required List<Map<String, dynamic>> routePoints,
    required double distance,
    required int duration,
  }) async {
    final event = EventFactory.createGenericEvent(
      eventType: EventTypes.mapRouteCalculated,
      source: EventSources.mapTaskMode,
      data: {
        'startPoint': startPoint,
        'endPoint': endPoint,
        'routePoints': routePoints,
        'distance': distance,
        'duration': duration,
      },
    );
    
    await _eventManager.publish(event);
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Sent route calculated event - ${event.toString()}');
    }
  }
  
  /// 销毁示例
  void dispose() {
    _eventListener.dispose();
    _individualDriverEventHandler.dispose();
    _eventManager.dispose();
    
    if (_debugMode) {
      debugPrint('CommunicationExample: Disposed');
    }
  }
}
```

## 初始化和集成

在 map_task_mode 的主入口点（例如 `main.dart`）中，初始化事件系统：

```dart
import 'package:flutter/material.dart';
import 'package:map_task_mode/communication/event_manager.dart';
import 'package:map_task_mode/communication/handlers/individual_driver_event_handler.dart';

void main() {
  // 初始化事件管理器
  final eventManager = EventManager();
  eventManager.initialize(debugMode: true);
  
  // 初始化事件处理器
  final individualDriverEventHandler = IndividualDriverEventHandler(
    eventManager: eventManager,
    debugMode: true,
  );
  
  runApp(MyApp(eventManager: eventManager));
}

class MyApp extends StatelessWidget {
  final EventManager eventManager;
  
  const MyApp({Key? key, required this.eventManager}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Map Task Mode',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(eventManager: eventManager),
    );
  }
}
```

## 注意事项

1. **保持事件定义一致**：
   - 确保 map_task_mode 和 individual_driver 中的事件定义完全一致
   - 任何更改都需要在两个仓库中同步更新

2. **避免循环依赖**：
   - 确保事件处理不会导致循环依赖
   - 使用事件 ID 和状态跟踪避免事件循环

3. **错误处理**：
   - 在事件处理器中捕获并处理所有异常
   - 使用事件协调器的超时机制处理无响应的情况

4. **资源清理**：
   - 在不再需要时，调用 `dispose()` 方法释放资源
   - 使用 `EventCoordinator.cleanupEvents()` 定期清理过期事件