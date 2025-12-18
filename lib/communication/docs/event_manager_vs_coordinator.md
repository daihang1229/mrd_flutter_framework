# EventManager 与 EventCoordinator 的区别

## 核心职责对比

### EventManager（事件管理器）

EventManager 是整个事件系统的**核心管理组件**，负责事件的基础生命周期管理。它是一个低级别的组件，主要职责包括：

1. **事件发布**：提供 `publish()` 方法，将事件分发到事件总线
2. **事件调度**：通过事件调度器将事件分发给对应的事件处理器
3. **事件历史记录**：维护已发布事件的历史记录，用于调试和追踪
4. **资源管理**：管理事件总线和事件调度器的生命周期

EventManager 是**单向通信**的核心，它只关注事件的发布和分发，不关心事件的响应和结果。

### EventCoordinator（事件协调器）

EventCoordinator 是建立在 EventManager 之上的**高级组件**，专注于**请求-响应模式**的通信。它的主要职责包括：

1. **请求-响应协调**：提供 `sendAndWait()` 方法，发送请求事件并等待响应事件
2. **超时处理**：管理请求的超时机制，避免无限等待
3. **响应匹配**：将响应事件与对应的请求事件匹配
4. **状态管理**：跟踪请求的状态（等待中、已完成、已超时等）
5. **资源清理**：定期清理过期的请求和响应

EventCoordinator 实现了**双向通信**，它关注事件的完整生命周期，包括请求的发送、响应的接收和结果的处理。

## 功能对比表

| 功能特性 | EventManager | EventCoordinator |
|---------|-------------|-----------------|
| 事件发布 | ✅ 基础发布功能 | ✅ 基于 EventManager 的发布 |
| 事件订阅 | ✅ 通过事件总线 | ❌ 不直接提供 |
| 事件调度 | ✅ 通过事件调度器 | ❌ 不直接提供 |
| 请求-响应模式 | ❌ 不支持 | ✅ 核心功能 |
| 超时处理 | ❌ 不支持 | ✅ 支持可配置的超时 |
| 响应匹配 | ❌ 不支持 | ✅ 自动匹配请求和响应 |
| 异步等待 | ❌ 不支持 | ✅ 支持 async/await |
| 历史记录 | ✅ 支持事件历史 | ✅ 支持请求-响应历史 |
| 资源清理 | ✅ 基础清理 | ✅ 高级清理（包括过期请求） |

## 使用场景对比

### EventManager 适用场景

1. **单向通知**：当只需要发布事件通知其他组件，不需要等待响应时
   ```dart
   // 发布位置更新事件，不关心响应
   final event = EventFactory.createMapLocationChangedEvent(
     source: EventSources.individualDriver,
     latitude: 39.9042,
     longitude: 116.4074,
   );
   await eventManager.publish(event);
   ```

2. **状态广播**：当需要广播状态变更给多个监听者时
   ```dart
   // 广播任务状态变更
   final event = EventFactory.createTaskUpdatedEvent(
     source: EventSources.individualDriver,
     taskId: 'task_123',
     taskData: {'status': 'completed'},
   );
   await eventManager.publish(event);
   ```

3. **低级别事件管理**：当需要直接访问事件总线或事件调度器时
   ```dart
   // 获取事件历史
   final history = eventManager.getHistory();
   ```

### EventCoordinator 适用场景

1. **请求-响应通信**：当需要发送请求并等待响应时
   ```dart
   // 发送路线计算请求并等待响应
   final result = await eventCoordinator.sendAndWait(
     eventType: 'request.getRoute',
     source: EventSources.individualDriver,
     data: {
       'startPoint': {'lat': 39.9042, 'lng': 116.4074},
       'endPoint': {'lat': 31.2304, 'lng': 121.4737},
     },
     timeout: Duration(seconds: 10),
   );
   ```

2. **远程过程调用（RPC）**：当需要调用另一个仓库中的功能并获取结果时
   ```dart
   // 调用地图服务计算距离
   final result = await eventCoordinator.sendAndWait(
     eventType: 'request.calculateDistance',
     source: EventSources.individualDriver,
     data: {
       'points': [
         {'lat': 39.9042, 'lng': 116.4074},
         {'lat': 31.2304, 'lng': 121.4737},
       ],
     },
   );
   final distance = result['distance'] as double;
   ```

3. **异步操作协调**：当需要协调多个异步操作时
   ```dart
   // 协调多个请求
   final routeResult = await eventCoordinator.sendAndWait(
     eventType: 'request.getRoute',
     source: EventSources.individualDriver,
     data: routeData,
   );
   
   final trafficResult = await eventCoordinator.sendAndWait(
     eventType: 'request.getTraffic',
     source: EventSources.individualDriver,
     data: {'routeId': routeResult['routeId']},
   );
   ```

## 代码实现对比

### EventManager 实现

```dart
class EventManager {
  // 事件总线
  final EventBus _eventBus;
  
  // 事件调度器
  final EventDispatcher _eventDispatcher;
  
  // 事件历史
  final List<BaseEvent> _eventHistory = [];
  
  // 最大历史记录大小
  int _maxHistorySize = 100;
  
  // 调试模式标志
  bool _debugMode = false;
  
  // 构造函数
  EventManager({
    EventBus? eventBus,
    EventDispatcher? eventDispatcher,
  }) : _eventBus = eventBus ?? EventBus(),
       _eventDispatcher = eventDispatcher ?? EventDispatcher();
  
  // 初始化
  void initialize({
    bool debugMode = false,
    int maxHistorySize = 100,
  }) {
    _debugMode = debugMode;
    _maxHistorySize = maxHistorySize;
    
    if (_debugMode) {
      debugPrint('EventManager: Initialized');
    }
  }
  
  // 发布事件
  Future<void> publish(BaseEvent event) async {
    if (_debugMode) {
      debugPrint('EventManager: Publishing event - ${event.toString()}');
    }
    
    // 添加到历史记录
    _addToHistory(event);
    
    // 发布到事件总线
    await _eventBus.publish(event);
    
    // 调度事件
    await _eventDispatcher.dispatch(event);
  }
  
  // 添加到历史记录
  void _addToHistory(BaseEvent event) {
    _eventHistory.add(event);
    
    // 限制历史记录大小
    if (_eventHistory.length > _maxHistorySize) {
      _eventHistory.removeAt(0);
    }
  }
  
  // 获取历史记录
  List<BaseEvent> getHistory() {
    return List.unmodifiable(_eventHistory);
  }
  
  // 销毁
  void dispose() {
    _eventBus.dispose();
    _eventDispatcher.dispose();
    _eventHistory.clear();
    
    if (_debugMode) {
      debugPrint('EventManager: Disposed');
    }
  }
}
```

### EventCoordinator 实现

```dart
class EventCoordinator {
  // 事件管理器
  final EventManager _eventManager;
  
  // 请求映射表，存储请求ID和对应的Completer
  final Map<String, Completer<Map<String, dynamic>>> _requestCompleters = {};
  
  // 请求超时映射表
  final Map<String, Timer> _requestTimers = {};
  
  // 调试模式标志
  bool _debugMode = false;
  
  // 构造函数
  EventCoordinator({
    required EventManager eventManager,
    bool debugMode = false,
  }) : _eventManager = eventManager,
       _debugMode = debugMode {
    // 监听响应事件
    _eventManager._eventBus.subscribe(_handleResponseEvent);
    
    if (_debugMode) {
      debugPrint('EventCoordinator: Initialized');
    }
  }
  
  // 发送请求并等待响应
  Future<Map<String, dynamic>> sendAndWait({
    required String eventType,
    required String source,
    required Map<String, dynamic> data,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    // 生成请求ID
    final requestId = '${eventType}_${DateTime.now().millisecondsSinceEpoch}';
    
    // 创建Completer
    final completer = Completer<Map<String, dynamic>>();
    _requestCompleters[requestId] = completer;
    
    // 设置超时
    _requestTimers[requestId] = Timer(timeout, () {
      if (!completer.isCompleted) {
        completer.completeError(TimeoutException('Request timed out', timeout));
        _requestCompleters.remove(requestId);
        _requestTimers.remove(requestId);
        
        if (_debugMode) {
          debugPrint('EventCoordinator: Request timed out - $requestId');
        }
      }
    });
    
    if (_debugMode) {
      debugPrint('EventCoordinator: Sending request - $requestId');
    }
    
    // 创建请求事件
    final requestEvent = EventFactory.createGenericEvent(
      eventType: eventType,
      source: source,
      data: {
        'requestId': requestId,
        ...data,
      },
    );
    
    // 发布请求事件
    await _eventManager.publish(requestEvent);
    
    // 等待响应
    try {
      return await completer.future;
    } finally {
      // 清理资源
      _requestTimers[requestId]?.cancel();
      _requestTimers.remove(requestId);
    }
  }
  
  // 发送响应
  Future<void> sendResponse({
    required String requestId,
    required bool success,
    Map<String, dynamic>? data,
    String? errorMessage,
  }) async {
    if (_debugMode) {
      debugPrint('EventCoordinator: Sending response for request - $requestId');
    }
    
    // 创建响应事件
    final responseEvent = EventFactory.createGenericEvent(
      eventType: 'response.$requestId',
      source: EventSources.mapTaskMode,
      data: {
        'requestId': requestId,
        'success': success,
        if (data != null) ...data,
        if (errorMessage != null) 'errorMessage': errorMessage,
      },
    );
    
    // 发布响应事件
    await _eventManager.publish(responseEvent);
  }
  
  // 处理响应事件
  void _handleResponseEvent(BaseEvent event) {
    // 检查是否是响应事件
    if (event.eventType.startsWith('response.')) {
      final requestId = event.data['requestId'] as String?;
      
      if (requestId != null && _requestCompleters.containsKey(requestId)) {
        final completer = _requestCompleters[requestId]!;
        
        if (!completer.isCompleted) {
          if (_debugMode) {
            debugPrint('EventCoordinator: Received response for request - $requestId');
          }
          
          // 完成请求
          completer.complete(event.data);
          
          // 清理资源
          _requestCompleters.remove(requestId);
          _requestTimers[requestId]?.cancel();
          _requestTimers.remove(requestId);
        }
      }
    }
  }
  
  // 清理过期事件
  void cleanupEvents() {
    final expiredRequestIds = <String>[];
    
    // 查找过期的请求
    _requestTimers.forEach((requestId, timer) {
      if (!timer.isActive) {
        expiredRequestIds.add(requestId);
      }
    });
    
    // 清理过期的请求
    for (final requestId in expiredRequestIds) {
      _requestCompleters.remove(requestId);
      _requestTimers.remove(requestId);
      
      if (_debugMode) {
        debugPrint('EventCoordinator: Cleaned up expired request - $requestId');
      }
    }
  }
  
  // 销毁
  void dispose() {
    // 取消所有定时器
    for (final timer in _requestTimers.values) {
      timer.cancel();
    }
    
    // 清理资源
    _requestCompleters.clear();
    _requestTimers.clear();
    
    if (_debugMode) {
      debugPrint('EventCoordinator: Disposed');
    }
  }
}
```

## 总结

### EventManager
- **低级别组件**：提供基础的事件发布和调度功能
- **单向通信**：只关注事件的发布，不关心响应
- **核心功能**：事件发布、事件调度、历史记录
- **使用场景**：单向通知、状态广播、低级别事件管理

### EventCoordinator
- **高级别组件**：建立在 EventManager 之上，提供更高级的功能
- **双向通信**：实现请求-响应模式的通信
- **核心功能**：请求-响应协调、超时处理、响应匹配
- **使用场景**：请求-响应通信、远程过程调用、异步操作协调

简而言之，EventManager 是事件系统的"心脏"，负责基础的事件流转；而 EventCoordinator 是事件系统的"大脑"，负责更复杂的通信协调。在实际应用中，它们通常配合使用，EventManager 处理基础的事件发布和订阅，EventCoordinator 处理需要等待响应的场景。