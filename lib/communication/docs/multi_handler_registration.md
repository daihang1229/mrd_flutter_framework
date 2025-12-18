# 多处理器注册与处理

本文档介绍如何在多个地方注册并处理同一类型的事件，以实现更灵活的事件处理机制。

## 概述

在事件驱动的架构中，有时需要在多个不同的组件中处理同一类型的事件。例如，位置变更事件可能需要被多个组件处理：

- 位置服务组件需要记录位置历史
- 地图组件需要更新地图显示
- 任务组件需要检查是否有与位置相关的任务

本通信架构支持在多个地方注册并处理同一类型的事件，实现了真正的发布-订阅模式。

## 实现原理

通信架构的 `EventManager` 和 `EventDispatcher` 已经设计为支持多处理器注册。当多个处理器注册同一事件类型时，事件发生时会依次调用所有注册的处理器。

### 关键实现

1. **EventManager** 维护了一个事件类型到处理器列表的映射：

```dart
// 在 EventManager 中
final Map<String, List<EventHandlerCallback>> _handlers = {};

void registerHandler(String eventType, EventHandlerCallback handler) {
  _handlers.putIfAbsent(eventType, () => []).add(handler);
}
```

2. **EventDispatcher** 在分发事件时，会调用所有注册的处理器：

```dart
// 在 EventDispatcher 中
Future<List<EventHandlingResult>> dispatch(BaseEvent event) async {
  final handlers = _getHandlersForEventType(event.eventType);
  final results = <EventHandlingResult>[];
  
  for (final handler in handlers) {
    final result = await handler(event);
    results.add(result);
  }
  
  return results;
}
```

## 使用方法

### 1. 创建多个事件处理器

创建多个继承自 `EventHandlerBase` 的处理器类，每个处理器关注事件的不同方面：

```dart
// 位置处理器
class LocationHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      // 处理位置变更，关注位置记录
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }
}

// 地图处理器
class MapHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      // 处理位置变更，关注地图更新
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }
}
```

### 2. 在应用中注册多个处理器

在应用初始化时，创建并注册多个处理器：

```dart
// 初始化通信架构
final communicationInitializer = CommunicationInitializer();
communicationInitializer.initialize();

// 创建并注册多个处理器
final locationHandler = LocationHandler(
  eventManager: communicationInitializer.eventManager,
);

final mapHandler = MapHandler(
  eventManager: communicationInitializer.eventManager,
);

final taskHandler = TaskHandler(
  eventManager: communicationInitializer.eventManager,
);

// 处理器会在构造函数中自动注册事件处理回调
```

### 3. 发送事件

发送事件的方式不变，事件会被分发到所有注册的处理器：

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

## 多仓库场景

在多仓库场景中，可以在不同的仓库中注册处理同一类型事件的处理器：

### 在 map_task_mode 中

```dart
// 在 map_task_mode 中定义事件类型
class EventTypes {
  static const String mapLocationChanged = 'map.locationChanged';
  // 其他事件类型...
}

// 在 map_task_mode 中创建地图处理器
class MapHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      // 处理位置变更，更新地图
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }
}
```

### 在 individual_driver 中

```dart
// individual_driver 引用 map_task_mode 中的事件类型
import 'package:map_task_mode/communication/events/event_definitions.dart';

// 在 individual_driver 中创建位置处理器
class LocationHandler extends EventHandlerBase {
  @override
  void registerEventHandlers() {
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      // 处理位置变更，记录位置历史
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }
}

// 在 individual_driver 中发送位置更新事件
final event = EventFactory.createMapLocationChangedEvent(
  source: EventSources.individualDriver,
  latitude: 39.9042,
  longitude: 116.4074,
  accuracy: 10.0,
);

await eventManager.publish(event);
```

## 注意事项

1. **处理顺序**：处理器的调用顺序不是确定的，不要依赖处理器的调用顺序。

2. **错误处理**：一个处理器的错误不会影响其他处理器的执行，每个处理器都会独立处理事件。

3. **性能考虑**：当处理器数量较多时，可能会影响性能，特别是当事件频繁发生时。可以考虑使用批处理或节流技术。

4. **资源管理**：确保在不再需要处理器时调用 `dispose()` 方法，以避免内存泄漏。

## 示例代码

完整的示例代码可以参考 [多处理器注册示例](../examples/multi_handler_example.dart)。