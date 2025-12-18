# 特定事件管理机制：EventDispatcher 与 EventHandler

在我们的多仓库通信架构中，管理特定事件或某类事件的职责主要由两个组件承担：**EventDispatcher**（事件调度器）和特定的 **EventHandler**（事件处理器）类。这两个组件共同构成了事件的精确分发和处理机制。

## EventDispatcher（事件调度器）

EventDispatcher 是事件分发的核心组件，负责将事件路由到对应的事件处理器。它维护了一个事件类型到事件处理器的映射表，确保每个事件都能被正确的处理器处理。

### 核心职责

1. **事件路由**：根据事件类型将事件分发给对应的处理器
2. **处理器注册**：提供注册和注销事件处理器的机制
3. **处理结果管理**：收集和管理事件处理结果

### 实现方式

```dart
class EventDispatcher {
  // 事件类型到处理器的映射
  final Map<String, List<EventHandlerBase>> _handlers = {};
  
  // 调试模式标志
  bool _debugMode = false;
  
  // 构造函数
  EventDispatcher({bool debugMode = false}) : _debugMode = debugMode;
  
  // 初始化
  void initialize({bool debugMode = false}) {
    _debugMode = debugMode;
    
    if (_debugMode) {
      debugPrint('EventDispatcher: Initialized');
    }
  }
  
  // 注册事件处理器
  void registerHandler(String eventType, EventHandlerBase handler) {
    if (_debugMode) {
      debugPrint('EventDispatcher: Registering handler for event type - $eventType');
    }
    
    if (!_handlers.containsKey(eventType)) {
      _handlers[eventType] = [];
    }
    
    if (!_handlers[eventType]!.contains(handler)) {
      _handlers[eventType]!.add(handler);
    }
  }
  
  // 注销事件处理器
  void unregisterHandler(String eventType, EventHandlerBase handler) {
    if (_debugMode) {
      debugPrint('EventDispatcher: Unregistering handler for event type - $eventType');
    }
    
    if (_handlers.containsKey(eventType)) {
      _handlers[eventType]!.remove(handler);
      
      if (_handlers[eventType]!.isEmpty) {
        _handlers.remove(eventType);
      }
    }
  }
  
  // 调度事件
  Future<List<EventHandlingResult>> dispatch(BaseEvent event) async {
    if (_debugMode) {
      debugPrint('EventDispatcher: Dispatching event - ${event.toString()}');
    }
    
    final results = <EventHandlingResult>[];
    
    // 获取对应的处理器
    final handlers = _handlers[event.eventType] ?? [];
    
    // 调用每个处理器
    for (final handler in handlers) {
      try {
        final result = await handler.handleEvent(event);
        results.add(result);
        
        if (_debugMode) {
          debugPrint('EventDispatcher: Handler ${handler.runtimeType} returned result - $result');
        }
      } catch (e, stackTrace) {
        debugPrint('EventDispatcher: Error handling event');
        debugPrint('Error: $e');
        debugPrint('StackTrace: $stackTrace');
        results.add(EventHandlingResult.failure);
      }
    }
    
    return results;
  }
  
  // 销毁
  void dispose() {
    _handlers.clear();
    
    if (_debugMode) {
      debugPrint('EventDispatcher: Disposed');
    }
  }
}
```

## EventHandlerBase（事件处理器基类）

EventHandlerBase 是所有事件处理器的基类，定义了事件处理的基本接口和通用功能。具体的事件处理器通过继承这个基类来实现特定类型事件的处理逻辑。

### 核心职责

1. **事件处理**：处理特定类型的事件
2. **处理器注册**：向事件调度器注册自己能处理的事件类型
3. **事件发布**：在需要时发布新的事件

### 实现方式

```dart
abstract class EventHandlerBase {
  // 事件管理器
  final EventManager _eventManager;
  
  // 已注册的事件类型
  final Set<String> _registeredEventTypes = {};
  
  // 调试模式标志
  bool debugMode = false;
  
  // 构造函数
  EventHandlerBase({
    EventManager? eventManager,
    this.debugMode = false,
  }) : _eventManager = eventManager ?? EventManager() {
    // 注册事件处理器
    registerEventHandlers();
    
    if (debugMode) {
      debugPrint('${runtimeType}: Initialized');
    }
  }
  
  // 注册事件处理器（由子类实现）
  void registerEventHandlers();
  
  // 注册处理器
  void registerHandler(String eventType) {
    if (debugMode) {
      debugPrint('${runtimeType}: Registering for event type - $eventType');
    }
    
    _eventManager._eventDispatcher.registerHandler(eventType, this);
    _registeredEventTypes.add(eventType);
  }
  
  // 注销处理器
  void unregisterHandler(String eventType) {
    if (debugMode) {
      debugPrint('${runtimeType}: Unregistering for event type - $eventType');
    }
    
    _eventManager._eventDispatcher.unregisterHandler(eventType, this);
    _registeredEventTypes.remove(eventType);
  }
  
  // 处理事件（由子类实现）
  Future<EventHandlingResult> handleEvent(BaseEvent event);
  
  // 发布事件
  Future<void> publishEvent(BaseEvent event) async {
    await _eventManager.publish(event);
  }
  
  // 销毁
  void dispose() {
    // 注销所有已注册的事件类型
    for (final eventType in _registeredEventTypes.toList()) {
      unregisterHandler(eventType);
    }
    
    if (debugMode) {
      debugPrint('${runtimeType}: Disposed');
    }
  }
}
```

## 具体事件处理器实现

在我们的架构中，有两个主要的具体事件处理器实现：MapEventHandler 和 TaskEventHandler。这些处理器分别负责处理地图相关事件和任务相关事件。

### MapEventHandler（地图事件处理器）

MapEventHandler 专门处理地图相关的事件，如位置更新、路线计算等。

```dart
class MapEventHandler extends EventHandlerBase {
  // 构造函数
  MapEventHandler({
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
    registerHandler(EventTypes.mapMarkerSelected);
    registerHandler(EventTypes.mapRouteCalculated);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('MapEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.mapLocationChanged:
        return _handleMapLocationChanged(event);
      case EventTypes.mapMarkerSelected:
        return _handleMapMarkerSelected(event);
      case EventTypes.mapRouteCalculated:
        return _handleMapRouteCalculated(event);
      default:
        if (debugMode) {
          debugPrint('MapEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  // 处理地图位置变更事件
  Future<EventHandlingResult> _handleMapLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 在这里处理地图位置变更逻辑
      // 例如：更新地图位置、计算路线等
      
      if (debugMode) {
        debugPrint('MapEventHandler: Map location changed to ($latitude, $longitude)');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandler: Error handling map location changed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  // 处理地图标记选中事件
  Future<EventHandlingResult> _handleMapMarkerSelected(BaseEvent event) async {
    try {
      final markerId = event.data['markerId'] as String;
      
      // 在这里处理地图标记选中逻辑
      // 例如：显示标记详情、高亮标记等
      
      if (debugMode) {
        debugPrint('MapEventHandler: Map marker selected - $markerId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandler: Error handling map marker selected event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  // 处理地图路线计算事件
  Future<EventHandlingResult> _handleMapRouteCalculated(BaseEvent event) async {
    try {
      final startPoint = event.data['startPoint'] as Map<String, dynamic>;
      final endPoint = event.data['endPoint'] as Map<String, dynamic>;
      final routePoints = event.data['routePoints'] as List<dynamic>;
      
      // 在这里处理地图路线计算逻辑
      // 例如：显示路线、计算时间等
      
      if (debugMode) {
        debugPrint('MapEventHandler: Map route calculated');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandler: Error handling map route calculated event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
}
```

### TaskEventHandler（任务事件处理器）

TaskEventHandler 专门处理任务相关的事件，如任务创建、更新、完成等。

```dart
class TaskEventHandler extends EventHandlerBase {
  // 构造函数
  TaskEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册需要处理的事件类型
    registerHandler(EventTypes.taskCreated);
    registerHandler(EventTypes.taskUpdated);
    registerHandler(EventTypes.taskCompleted);
    registerHandler(EventTypes.taskCancelled);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('TaskEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.taskCreated:
        return _handleTaskCreated(event);
      case EventTypes.taskUpdated:
        return _handleTaskUpdated(event);
      case EventTypes.taskCompleted:
        return _handleTaskCompleted(event);
      case EventTypes.taskCancelled:
        return _handleTaskCancelled(event);
      default:
        if (debugMode) {
          debugPrint('TaskEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  // 处理任务创建事件
  Future<EventHandlingResult> _handleTaskCreated(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'] as String;
      final taskData = event.data['taskData'] as Map<String, dynamic>;
      
      // 在这里处理任务创建逻辑
      // 例如：创建任务、显示任务等
      
      if (debugMode) {
        debugPrint('TaskEventHandler: Task created - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('TaskEventHandler: Error handling task created event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  // 处理任务更新事件
  Future<EventHandlingResult> _handleTaskUpdated(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'] as String;
      final taskData = event.data['taskData'] as Map<String, dynamic>;
      
      // 在这里处理任务更新逻辑
      // 例如：更新任务状态、刷新UI等
      
      if (debugMode) {
        debugPrint('TaskEventHandler: Task updated - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('TaskEventHandler: Error handling task updated event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  // 处理任务完成事件
  Future<EventHandlingResult> _handleTaskCompleted(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'] as String;
      
      // 在这里处理任务完成逻辑
      // 例如：更新任务状态、显示完成提示等
      
      if (debugMode) {
        debugPrint('TaskEventHandler: Task completed - $taskId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('TaskEventHandler: Error handling task completed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  // 处理任务取消事件
  Future<EventHandlingResult> _handleTaskCancelled(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'] as String;
      final reason = event.data['reason'] as String?;
      
      // 在这里处理任务取消逻辑
      // 例如：更新任务状态、显示取消原因等
      
      if (debugMode) {
        debugPrint('TaskEventHandler: Task cancelled - $taskId, reason: $reason');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('TaskEventHandler: Error handling task cancelled event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
}
```

## 事件处理结果

为了标准化事件处理的结果，我们定义了 EventHandlingResult 枚举：

```dart
enum EventHandlingResult {
  success,  // 事件处理成功
  failure,  // 事件处理失败
  ignored,  // 事件被忽略（不适用于当前处理器）
}
```

## 事件处理流程

1. **事件发布**：通过 EventManager 发布事件
2. **事件调度**：EventDispatcher 根据事件类型找到对应的处理器
3. **事件处理**：对应的 EventHandler 处理事件
4. **结果返回**：EventHandler 返回处理结果
5. **结果收集**：EventDispatcher 收集所有处理器的处理结果

```mermaid
sequenceDiagram
    participant App as 应用层
    participant EM as EventManager
    participant ED as EventDispatcher
    participant EH as EventHandler
    
    App->>EM: 1. 发布事件
    EM->>ED: 2. 调度事件
    ED->>EH: 3. 处理事件
    EH-->>ED: 4. 返回处理结果
    ED-->>EM: 5. 返回处理结果集合
    EM-->>App: 6. 返回处理结果
```

## 自定义事件处理器

架构支持创建自定义事件处理器，只需继承 EventHandlerBase 类并实现相应的方法：

```dart
class CustomEventHandler extends EventHandlerBase {
  // 构造函数
  CustomEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册需要处理的事件类型
    registerHandler('custom.event.type');
    registerHandler('another.custom.event');
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    switch (event.eventType) {
      case 'custom.event.type':
        return _handleCustomEvent(event);
      case 'another.custom.event':
        return _handleAnotherCustomEvent(event);
      default:
        return EventHandlingResult.ignored;
    }
  }
  
  // 处理自定义事件
  Future<EventHandlingResult> _handleCustomEvent(BaseEvent event) async {
    // 自定义事件处理逻辑
    return EventHandlingResult.success;
  }
  
  // 处理另一个自定义事件
  Future<EventHandlingResult> _handleAnotherCustomEvent(BaseEvent event) async {
    // 自定义事件处理逻辑
    return EventHandlingResult.success;
  }
}
```

## 总结

在我们的多仓库通信架构中，特定事件或某类事件的管理主要由 EventDispatcher 和具体的 EventHandler 实现类负责：

1. **EventDispatcher**：
   - 负责事件的路由和分发
   - 维护事件类型到处理器的映射
   - 收集和管理事件处理结果

2. **EventHandler**：
   - 负责处理特定类型的事件
   - 实现具体的事件处理逻辑
   - 可以发布新的事件

这种设计实现了事件的精确分发和处理，同时保持了良好的扩展性和可维护性。通过添加新的 EventHandler 实现类，可以轻松扩展系统以处理新的事件类型。