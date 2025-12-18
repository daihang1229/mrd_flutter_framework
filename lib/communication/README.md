# 通信架构

本通信架构提供了一种基于事件的通信机制，用于在不同组件之间传递消息和数据。它支持单向和双向通信，并且易于维护和扩展。

> **新增功能**: 
> - 支持在多个地方注册并处理同一类型的事件，详见 [多处理器注册与处理](docs/multi_handler_registration.md) 文档。
> - 支持灵活处理器，允许同一个处理器在多处使用并自定义处理逻辑，详见 [灵活处理器使用指南](docs/flexible_handler_usage.md) 文档。

## 核心组件

### 1. EventManager

事件管理器是通信架构的核心，负责事件的发布和订阅。它使用 Dart 的 Stream API 实现事件的异步传递。

```dart
// 发布事件
await eventManager.publish(event);

// 订阅特定类型的事件
final subscription = eventManager.subscribe('event.type', (event) {
  // 处理事件
});
```

### 2. EventHandler

事件处理器用于处理特定类型的事件，实现特定的业务逻辑，并可能发布新的事件。所有事件处理器都继承自 `EventHandlerBase` 抽象类。

```dart
class MapEventHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    // 注册事件处理器
    registerHandler(EventTypes.mapLocationChanged);
    registerHandler(EventTypes.mapMarkerSelected);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    // 处理事件
    switch (event.eventType) {
      case EventTypes.mapLocationChanged:
        return _handleLocationChanged(event);
      // 其他事件类型...
    }
  }
}
```

### 3. EventDispatcher

事件分发器负责将事件分发到对应的事件处理器。它维护了一个事件类型到事件处理器的映射表。

```dart
// 注册事件处理器
eventDispatcher.registerHandler(eventType, handler);

// 分发事件
final result = await eventDispatcher.dispatch(event);
```

### 4. EventCoordinator

事件协调器提供了请求-响应模式的通信机制，允许发送请求并等待响应。

```dart
// 发送请求并等待响应
final result = await eventCoordinator.sendAndWait(
  eventType: 'request.getRoute',
  source: EventSources.individualDriver,
  data: {
    'startPoint': {'lat': 39.9042, 'lng': 116.4074},
    'endPoint': {'lat': 31.2304, 'lng': 121.4737},
  },
  timeout: const Duration(seconds: 10),
);

// 发送响应
await eventCoordinator.sendResponse(
  requestId: requestId,
  success: true,
  data: responseData,
);
```

### 5. CommunicationInitializer

通信初始化器负责初始化通信架构的各个组件，并提供对这些组件的访问。

```dart
// 初始化通信架构
final communicationInitializer = CommunicationInitializer();
communicationInitializer.initialize(debugMode: true);

// 获取事件管理器
final eventManager = communicationInitializer.eventManager;

// 获取事件协调器
final eventCoordinator = communicationInitializer.eventCoordinator;
```

## 事件定义

事件定义包括事件类型、事件源和事件数据。

```dart
// 事件类型
class EventTypes {
  static const String mapLocationChanged = 'map.locationChanged';
  static const String mapMarkerSelected = 'map.markerSelected';
  static const String mapRouteCalculated = 'map.routeCalculated';
  static const String taskUpdated = 'task.updated';
  // 其他事件类型...
}

// 事件源
class EventSources {
  static const String mapTaskMode = 'map_task_mode';
  static const String individualDriver = 'individual_driver';
  // 其他事件源...
}

// 创建事件
final event = EventFactory.createMapLocationChangedEvent(
  source: EventSources.individualDriver,
  latitude: 39.9042,
  longitude: 116.4074,
  accuracy: 10.0,
);
```

## 使用示例

### 1. 创建和使用事件处理器

```dart
// 创建地图事件处理器
final mapEventHandler = MapEventHandlerExample(
  eventManager: communicationInitializer.eventManager,
  debugMode: true,
  onLocationChanged: (latitude, longitude) {
    // 处理位置变更
  },
  onMarkerSelected: (markerId) {
    // 处理标记选择
  },
);
```

### 2. 发送事件

```dart
// 创建事件
final event = EventFactory.createMapLocationChangedEvent(
  source: EventSources.individualDriver,
  latitude: 39.9042,
  longitude: 116.4074,
  accuracy: 10.0,
);

// 发布事件
await communicationInitializer.eventManager.publish(event);
```

### 3. 发送请求并等待响应

```dart
// 发送请求并等待响应
final result = await communicationInitializer.eventCoordinator.sendAndWait(
  eventType: 'request.getRoute',
  source: EventSources.individualDriver,
  data: {
    'startPoint': {'lat': 39.9042, 'lng': 116.4074},
    'endPoint': {'lat': 31.2304, 'lng': 121.4737},
  },
  timeout: const Duration(seconds: 10),
);

// 处理响应
if (result['success'] == true) {
  final distance = result['distance'];
  final duration = result['duration'];
  print('路线长度：$distance 米，预计时间：$duration 秒');
} else {
  print('路线计算失败：${result['message']}');
}
```

## 多仓库通信

本通信架构支持多仓库之间的通信，特别是在 `individual_driver` 和 `map_task_mode` 两个仓库之间。

### 单向通信

单向通信是指一个仓库发送事件，另一个仓库接收并处理事件，但不需要返回响应。

```dart
// 在 individual_driver 中发送事件
final event = EventFactory.createMapLocationChangedEvent(
  source: EventSources.individualDriver,
  latitude: 39.9042,
  longitude: 116.4074,
  accuracy: 10.0,
);

await eventManager.publish(event);

// 在 map_task_mode 中处理事件
class MapEventHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      // 处理位置变更事件
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }
}
```

### 双向通信

双向通信是指一个仓库发送请求，另一个仓库处理请求并返回响应。

```dart
// 在 individual_driver 中发送请求
final result = await eventCoordinator.sendAndWait(
  eventType: 'request.getRoute',
  source: EventSources.individualDriver,
  data: {
    'startPoint': {'lat': 39.9042, 'lng': 116.4074},
    'endPoint': {'lat': 31.2304, 'lng': 121.4737},
  },
  timeout: const Duration(seconds: 10),
);

// 在 map_task_mode 中处理请求
class RequestHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler('request.getRoute');
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == 'request.getRoute') {
      // 处理路线计算请求
      return _handleRouteRequest(event);
    }
    return EventHandlingResult.ignored;
  }
  
  Future<EventHandlingResult> _handleRouteRequest(BaseEvent event) async {
    // 提取请求数据
    final startPoint = event.data['startPoint'] as Map<String, dynamic>;
    final endPoint = event.data['endPoint'] as Map<String, dynamic>;
    final requestId = event.data['requestId'] as String;
    
    // 处理请求...
    
    // 发送响应
    await eventCoordinator.sendResponse(
      requestId: requestId,
      success: true,
      data: responseData,
    );
    
    return EventHandlingResult.success;
  }
}
```

## 设计原则

1. **解耦**：通过事件机制实现组件之间的解耦，减少直接依赖。
2. **可扩展**：可以方便地添加新的事件类型和事件处理器。
3. **可测试**：每个组件都可以独立测试，提高代码质量。
4. **可维护**：通过集中管理事件处理逻辑，提高代码的可维护性。
5. **可追溯**：通过事件处理器的集中管理，使得代码更容易追溯。

## 文档

更多详细信息，请参阅以下文档：

- [事件管理器与协调器的区别](docs/event_manager_vs_coordinator.md)
- [事件处理器与分发器](docs/event_handlers_and_dispatcher.md)
- [请求 ID 说明](docs/request_id_explanation.md)
- [响应接收机制](docs/response_receiving_mechanism.md)
- [事件完成器更新机制](docs/event_completers_update_mechanism.md)

## 示例

- [处理器使用示例](examples/handler_usage_example.dart)
- [处理器响应示例](examples/handler_response_example.dart)
- [请求-响应示例](examples/request_response_demo.dart)
- [请求-响应指南](docs/request_response_guide.md)