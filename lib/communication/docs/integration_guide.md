# 通信架构集成指南

本文档提供了将通信架构集成到现有项目中的步骤和最佳实践。

## 集成步骤

### 1. 初始化通信架构

在应用程序启动时，初始化通信架构：

```dart
// main.dart

import 'package:flutter/material.dart';
import 'package:individual_driver/communication/communication_initializer.dart';

void main() {
  // 初始化通信架构
  final communicationInitializer = CommunicationInitializer();
  communicationInitializer.initialize(debugMode: true);
  
  runApp(MyApp(communicationInitializer: communicationInitializer));
}

class MyApp extends StatelessWidget {
  final CommunicationInitializer communicationInitializer;
  
  const MyApp({Key? key, required this.communicationInitializer}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(communicationInitializer: communicationInitializer),
    );
  }
}
```

### 2. 在需要的地方使用通信架构

在需要使用通信架构的地方，通过依赖注入获取通信初始化器：

```dart
// my_home_page.dart

import 'package:flutter/material.dart';
import 'package:individual_driver/communication/communication_initializer.dart';
import 'package:individual_driver/communication/event_listener.dart';
import 'package:individual_driver/communication/events/event_definitions.dart';

class MyHomePage extends StatefulWidget {
  final CommunicationInitializer communicationInitializer;
  
  const MyHomePage({Key? key, required this.communicationInitializer}) : super(key: key);
  
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 事件监听器
  late final EventListener _eventListener;
  
  @override
  void initState() {
    super.initState();
    
    // 创建事件监听器
    _eventListener = EventListener(
      eventManager: widget.communicationInitializer.eventManager,
      debugMode: true,
    );
    
    // 设置事件监听
    _setupEventListeners();
  }
  
  /// 设置事件监听
  void _setupEventListeners() {
    // 监听地图位置变更事件
    _eventListener.listen(
      EventTypes.mapLocationChanged,
      (event) {
        // 处理位置变更事件
        final latitude = event.data['latitude'] as double;
        final longitude = event.data['longitude'] as double;
        print('位置已更新：($latitude, $longitude)');
      },
    );
  }
  
  /// 发送位置更新事件
  Future<void> _sendLocationUpdate() async {
    // 创建事件
    final event = EventFactory.createMapLocationChangedEvent(
      source: EventSources.individualDriver,
      latitude: 39.9042,
      longitude: 116.4074,
      accuracy: 10.0,
    );
    
    // 发布事件
    await widget.communicationInitializer.eventManager.publish(event);
  }
  
  @override
  void dispose() {
    // 销毁事件监听器
    _eventListener.dispose();
    
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    // 构建 UI
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Home Page'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _sendLocationUpdate,
          child: const Text('发送位置更新'),
        ),
      ),
    );
  }
}
```

### 3. 创建自定义事件处理器

如果需要处理特定类型的事件，可以创建自定义事件处理器：

```dart
// my_event_handler.dart

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:individual_driver/communication/event_dispatcher.dart';
import 'package:individual_driver/communication/event_handler_base.dart';
import 'package:individual_driver/communication/event_manager.dart';
import 'package:individual_driver/communication/events/event_definitions.dart';

/// 自定义事件处理器
class MyEventHandler extends EventHandlerBase {
  /// 构造函数
  MyEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册需要处理的事件类型
    registerHandler(EventTypes.mapLocationChanged);
    registerHandler(EventTypes.taskUpdated);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('MyEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.mapLocationChanged:
        return _handleLocationChanged(event);
      case EventTypes.taskUpdated:
        return _handleTaskUpdated(event);
      default:
        if (debugMode) {
          debugPrint('MyEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 处理位置变更事件
  Future<EventHandlingResult> _handleLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 在这里处理位置变更逻辑
      
      if (debugMode) {
        debugPrint('MyEventHandler: Location changed to ($latitude, $longitude)');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MyEventHandler: Error handling location changed event');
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
      
      if (debugMode) {
        debugPrint('MyEventHandler: Task updated - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MyEventHandler: Error handling task updated event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
}
```

### 4. 注册自定义事件处理器

在应用程序启动时，注册自定义事件处理器：

```dart
// main.dart

import 'package:flutter/material.dart';
import 'package:individual_driver/communication/communication_initializer.dart';
import 'package:individual_driver/my_event_handler.dart';

void main() {
  // 初始化通信架构
  final communicationInitializer = CommunicationInitializer();
  communicationInitializer.initialize(debugMode: true);
  
  // 创建并注册自定义事件处理器
  final myEventHandler = MyEventHandler(
    eventManager: communicationInitializer.eventManager,
    debugMode: true,
  );
  
  runApp(MyApp(communicationInitializer: communicationInitializer));
}
```

## 在 map_task_mode 中的集成

在 map_task_mode 仓库中，需要实现相同的通信架构，并确保事件定义完全一致。

### 1. 初始化通信架构

```dart
// main.dart

import 'package:flutter/material.dart';
import 'package:map_task_mode/communication/communication_initializer.dart';
import 'package:map_task_mode/communication/handlers/individual_driver_event_handler.dart';

void main() {
  // 初始化通信架构
  final communicationInitializer = CommunicationInitializer();
  communicationInitializer.initialize(debugMode: true);
  
  // 创建并注册事件处理器
  final individualDriverEventHandler = IndividualDriverEventHandler(
    eventManager: communicationInitializer.eventManager,
    debugMode: true,
  );
  
  runApp(MyApp(communicationInitializer: communicationInitializer));
}
```

### 2. 发送事件到 individual_driver

```dart
// map_page.dart

import 'package:flutter/material.dart';
import 'package:map_task_mode/communication/communication_initializer.dart';
import 'package:map_task_mode/communication/events/event_definitions.dart';

class MapPage extends StatefulWidget {
  final CommunicationInitializer communicationInitializer;
  
  const MapPage({Key? key, required this.communicationInitializer}) : super(key: key);
  
  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  /// 发送地图位置更新事件
  Future<void> _sendMapLocationUpdate() async {
    // 创建事件
    final event = EventFactory.createMapLocationChangedEvent(
      source: EventSources.mapTaskMode,
      latitude: 39.9042,
      longitude: 116.4074,
      accuracy: 10.0,
    );
    
    // 发布事件
    await widget.communicationInitializer.eventManager.publish(event);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map Page'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _sendMapLocationUpdate,
          child: const Text('发送地图位置更新'),
        ),
      ),
    );
  }
}
```

## 最佳实践

### 1. 使用依赖注入

通过依赖注入传递通信初始化器，避免全局状态：

```dart
// 不推荐
final communicationInitializer = CommunicationInitializer();

// 推荐
class MyWidget extends StatelessWidget {
  final CommunicationInitializer communicationInitializer;
  
  const MyWidget({Key? key, required this.communicationInitializer}) : super(key: key);
  
  // ...
}
```

### 2. 资源清理

在不再需要时，释放资源：

```dart
@override
void dispose() {
  // 销毁事件监听器
  _eventListener.dispose();
  
  super.dispose();
}
```

### 3. 错误处理

在事件处理器中捕获并处理所有异常：

```dart
try {
  // 处理事件
  return EventHandlingResult.success;
} catch (e, stackTrace) {
  debugPrint('Error handling event: $e');
  debugPrint('StackTrace: $stackTrace');
  return EventHandlingResult.failure;
}
```

### 4. 调试模式

在开发环境中启用调试模式，方便排查问题：

```dart
// 开发环境
communicationInitializer.initialize(debugMode: true);

// 生产环境
communicationInitializer.initialize(debugMode: false);
```

### 5. 事件命名规范

使用点分隔的命名空间，使用动词过去式表示事件已发生：

```dart
// 推荐
static const String mapLocationChanged = 'map.location.changed';
static const String taskUpdated = 'task.updated';

// 不推荐
static const String changeMapLocation = 'changeMapLocation';
static const String updateTask = 'updateTask';
```

### 6. 事件数据结构

保持事件数据结构简单明了，避免在事件中包含大量数据：

```dart
// 推荐
final event = EventFactory.createGenericEvent(
  eventType: EventTypes.taskUpdated,
  source: EventSources.individualDriver,
  data: {
    'taskId': taskId,
    'status': 'completed',
  },
);

// 不推荐
final event = EventFactory.createGenericEvent(
  eventType: EventTypes.taskUpdated,
  source: EventSources.individualDriver,
  data: {
    'taskId': taskId,
    'status': 'completed',
    'task': task, // 包含整个任务对象
    'history': taskHistory, // 包含任务历史记录
    // ...
  },
);
```

### 7. 避免循环依赖

确保事件处理不会导致循环依赖：

```dart
// 不推荐
void _handleEvent(BaseEvent event) {
  // 处理事件
  
  // 发布相同类型的事件，可能导致循环依赖
  _eventManager.publish(EventFactory.createGenericEvent(
    eventType: event.eventType,
    source: EventSources.individualDriver,
    data: {},
  ));
}

// 推荐
void _handleEvent(BaseEvent event) {
  // 处理事件
  
  // 发布不同类型的事件，避免循环依赖
  _eventManager.publish(EventFactory.createGenericEvent(
    eventType: 'response.${event.eventType}',
    source: EventSources.individualDriver,
    data: {},
  ));
}
```

## 常见问题

### 1. 事件没有被处理

可能的原因：
- 事件处理器没有注册
- 事件类型不匹配
- 事件处理器中有错误

解决方案：
- 确保事件处理器已正确注册
- 检查事件类型是否完全匹配
- 启用调试模式，查看错误日志

### 2. 事件处理器重复注册

可能的原因：
- 多次调用 `registerHandler` 方法
- 多次创建事件处理器实例

解决方案：
- 使用单例模式创建事件处理器
- 在 `registerEventHandlers` 方法中检查是否已注册

### 3. 内存泄漏

可能的原因：
- 没有取消事件订阅
- 没有销毁事件处理器

解决方案：
- 在 `dispose` 方法中取消事件订阅
- 在 `dispose` 方法中销毁事件处理器

### 4. 事件定义不一致

可能的原因：
- 两个仓库中的事件定义不一致

解决方案：
- 将事件定义提取到一个共享包中
- 确保两个仓库中的事件定义完全一致