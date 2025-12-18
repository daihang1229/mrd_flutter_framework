# 灵活处理器使用指南

本文档介绍如何使用灵活处理器（FlexibleEventHandler）在多处注册并处理同一类型的事件，使得同一个处理器可以在不同的地方使用，并且在每个使用处自定义处理逻辑。同时，灵活处理器也支持直接处理公共事件。

## 概述

在事件驱动的架构中，有时需要在多个不同的地方处理同一类型的事件，但处理逻辑可能各不相同。例如，位置变更事件可能需要在不同的地方进行不同的处理：

- 在位置服务中，需要记录位置历史
- 在地图组件中，需要更新地图显示
- 在任务组件中，需要检查是否有与位置相关的任务

传统的事件处理器通常在处理器类中硬编码处理逻辑，这使得处理器难以在多处使用。灵活处理器（FlexibleEventHandler）通过允许在创建处理器实例时提供自定义的处理逻辑，解决了这个问题。

## 灵活处理器的实现

灵活处理器（FlexibleEventHandler）是一个特殊的事件处理器，它允许在多处注册同一事件类型的处理逻辑，并且可以直接处理公共事件。它的核心是一个事件类型到处理回调函数列表的映射，以及一个公共事件类型集合：

```dart
class FlexibleEventHandler extends EventHandlerBase {
  // 事件处理回调映射
  final Map<String, List<Future<EventHandlingResult> Function(BaseEvent)>> _eventCallbacks = {};
  
  // 公共事件类型集合
  final Set<String> _commonEventTypes = {};
  
  // 其他代码...
}
```

当事件发生时，灵活处理器会根据事件类型决定是调用公共事件处理方法还是调用注册的回调函数：

```dart
@override
Future<EventHandlingResult> handleEvent(BaseEvent event) async {
  final eventType = event.eventType;
  final isCommonEvent = _commonEventTypes.contains(eventType);
  final hasCallbacks = _eventCallbacks.containsKey(eventType) && (_eventCallbacks[eventType]?.isNotEmpty ?? false);
  
  // 处理结果列表
  final results = <EventHandlingResult>[];
  
  // 如果是公共事件，则调用公共事件处理方法
  if (isCommonEvent) {
    try {
      final result = await handleCommonEvent(event);
      results.add(result);
    } catch (e) {
      if (debugMode) {
        debugPrint('${runtimeType.toString()}: Error handling common event - $e');
      }
      results.add(EventHandlingResult.failure);
    }
  }
  
  // 如果有回调函数，则调用所有回调函数
  if (hasCallbacks) {
    final callbacks = _eventCallbacks[eventType]!;
    
    for (final callback in callbacks) {
      try {
        final result = await callback(event);
        results.add(result);
      } catch (e) {
        if (debugMode) {
          debugPrint('${runtimeType.toString()}: Error handling event with callback - $e');
        }
        results.add(EventHandlingResult.failure);
      }
    }
  }
  
  // 返回适当的结果
  // ...
}
```

## 使用方法

### 1. 创建灵活处理器

首先，创建一个灵活处理器实例，可以是直接使用 FlexibleEventHandler 类，也可以是继承 FlexibleEventHandler 类：

```dart
// 直接使用 FlexibleEventHandler 类
final flexibleHandler = FlexibleEventHandler(
  eventManager: communicationInitializer.eventManager,
  debugMode: true,
);

// 或者继承 FlexibleEventHandler 类
class CustomFlexibleEventHandler extends FlexibleEventHandler {
  CustomFlexibleEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        ) {
    // 注册公共事件类型
    registerCommonEventType(EventTypes.taskUpdated);
  }
  
  @override
  Future<EventHandlingResult> handleCommonEvent(BaseEvent event) async {
    // 处理公共事件
    switch (event.eventType) {
      case EventTypes.taskUpdated:
        return _handleTaskUpdated(event);
      default:
        return EventHandlingResult.ignored;
    }
  }
  
  Future<EventHandlingResult> _handleTaskUpdated(BaseEvent event) async {
    // 处理任务更新事件
    // ...
    return EventHandlingResult.success;
  }
}
```

### 2. 注册公共事件类型

如果需要直接处理某些事件类型，可以将它们注册为公共事件类型：

```dart
// 注册公共事件类型
flexibleHandler.registerCommonEventType(EventTypes.taskUpdated);
```

### 3. 在多处注册自定义处理逻辑

然后，在不同的地方注册同一事件类型的处理逻辑：

```dart
// 位置记录处理 - 用于记录位置历史
flexibleHandler.registerEventHandlerWithCallback(
  EventTypes.mapLocationChanged,
  (event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 记录位置变化
      print('位置记录: 位置已更新 ($latitude, $longitude)');
      
      // 这里可以进行位置记录相关的处理
      
      return EventHandlingResult.success;
    } catch (e) {
      print('位置记录: 处理位置变更事件失败 - $e');
      return EventHandlingResult.failure;
    }
  },
);

// 地图更新处理 - 用于更新地图显示
flexibleHandler.registerEventHandlerWithCallback(
  EventTypes.mapLocationChanged,
  (event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 记录地图更新
      print('地图更新: 地图已更新到位置 ($latitude, $longitude)');
      
      // 这里可以进行地图更新相关的处理
      
      return EventHandlingResult.success;
    } catch (e) {
      print('地图更新: 处理位置变更事件失败 - $e');
      return EventHandlingResult.failure;
    }
  },
);
```

### 4. 发送事件

发送事件的方式不变，事件会被分发到灵活处理器，然后由灵活处理器根据事件类型决定是调用公共事件处理方法还是调用注册的回调函数：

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

在多仓库场景中，可以在不同的仓库中使用同一个灵活处理器：

### 在 map_task_mode 中

```dart
// 在 map_task_mode 中定义事件类型和灵活处理器
class EventTypes {
  static const String mapLocationChanged = 'map.locationChanged';
  static const String taskUpdated = 'task.updated';
  // 其他事件类型...
}

class FlexibleEventHandler extends EventHandlerBase {
  // 实现代码...
}
```

### 在 individual_driver 中

```dart
// individual_driver 引用 map_task_mode 中的事件类型和灵活处理器
import 'package:map_task_mode/communication/events/event_definitions.dart';
import 'package:map_task_mode/communication/flexible_event_handler.dart';

// 创建自定义灵活处理器
class CustomFlexibleEventHandler extends FlexibleEventHandler {
  CustomFlexibleEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        ) {
    // 注册公共事件类型
    registerCommonEventType(EventTypes.taskUpdated);
  }
  
  @override
  Future<EventHandlingResult> handleCommonEvent(BaseEvent event) async {
    // 处理公共事件
    switch (event.eventType) {
      case EventTypes.taskUpdated:
        return _handleTaskUpdated(event);
      default:
        return EventHandlingResult.ignored;
    }
  }
  
  Future<EventHandlingResult> _handleTaskUpdated(BaseEvent event) async {
    // 处理任务更新事件
    // ...
    return EventHandlingResult.success;
  }
}

// 创建自定义灵活处理器实例
final flexibleHandler = CustomFlexibleEventHandler(
  eventManager: communicationInitializer.eventManager,
  debugMode: true,
);

// 在不同的地方注册处理逻辑
flexibleHandler.registerEventHandlerWithCallback(
  EventTypes.mapLocationChanged,
  (event) async {
    // 处理位置变更
    return EventHandlingResult.success;
  },
);

// 发送事件
final event = EventFactory.createMapLocationChangedEvent(
  source: EventSources.individualDriver,
  latitude: 39.9042,
  longitude: 116.4074,
  accuracy: 10.0,
);

await eventManager.publish(event);
```

## 优势

使用灵活处理器有以下优势：

1. **灵活性**：可以在多处注册同一事件类型的处理逻辑，每个地方可以有不同的处理逻辑。同时，也可以直接处理公共事件。

2. **可维护性**：处理逻辑与使用处紧密结合，使得代码更容易理解和维护。

3. **可扩展性**：可以方便地添加新的处理逻辑，而不需要修改处理器类。

4. **可测试性**：可以单独测试每个处理逻辑，提高代码质量。

5. **统一性**：可以在同一个处理器中同时处理公共事件和自定义事件，使得代码更加统一。

## 注意事项

1. **处理顺序**：回调函数的调用顺序不是确定的，不要依赖回调函数的调用顺序。

2. **错误处理**：一个回调函数的错误不会影响其他回调函数的执行，每个回调函数都会独立处理事件。

3. **性能考虑**：当回调函数数量较多时，可能会影响性能，特别是当事件频繁发生时。可以考虑使用批处理或节流技术。

4. **资源管理**：确保在不再需要处理器时调用 `dispose()` 方法，以避免内存泄漏。

## 示例代码

完整的示例代码可以参考：

- [灵活处理器示例](../examples/flexible_handler_example.dart)：展示如何在多处注册并处理同一类型的事件。
- [增强型灵活处理器示例](../examples/enhanced_flexible_handler_example.dart)：展示如何同时处理公共事件和自定义事件。