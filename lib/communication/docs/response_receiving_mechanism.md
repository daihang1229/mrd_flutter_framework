# 请求方如何接收响应消息

在我们的请求-响应通信架构中，请求方发送请求后需要等待并接收响应消息。这个过程是如何实现的呢？本文档详细解释了这一机制。

## 整体流程概述

请求方接收响应消息的流程如下：

1. 请求方调用 `EventCoordinator.sendAndWait()` 方法发送请求
2. `sendAndWait()` 方法创建一个 `Completer` 对象，并将其与 `requestId` 关联
3. `sendAndWait()` 方法发布请求事件后，等待 `Completer` 完成
4. 当响应事件到达时，`EventCoordinator` 内部的事件监听器会捕获它
5. 事件监听器根据响应事件中的 `requestId` 找到对应的 `Completer`
6. 事件监听器使用响应数据完成 `Completer`
7. `sendAndWait()` 方法的 `await` 结束，返回响应数据

## 详细实现机制

### 1. 创建 Completer 并关联 requestId

当请求方调用 `EventCoordinator.sendAndWait()` 方法时，会创建一个 `Completer<Map<String, dynamic>>` 对象，并将其存储在 `_eventCompleters` 映射表中，以 `requestId` 为键：

```dart
// 在 EventCoordinator.sendAndWait() 方法中
final requestId = '${eventType}_${DateTime.now().millisecondsSinceEpoch}';
final completer = Completer<Map<String, dynamic>>();
_eventCompleters[requestId] = completer;
```

### 2. 发布请求事件并等待响应

发布请求事件后，`sendAndWait()` 方法会等待 `Completer` 完成：

```dart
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

// 设置超时
Timer? timeoutTimer;
if (timeout != null) {
  timeoutTimer = Timer(timeout, () {
    if (_eventCompleters.containsKey(requestId)) {
      _eventCompleters[requestId]!.completeError(
        TimeoutException('Request timed out after ${timeout.inSeconds} seconds'),
      );
      _eventCompleters.remove(requestId);
    }
  });
}

// 等待响应
try {
  return await completer.future;
} finally {
  timeoutTimer?.cancel();
  _eventCompleters.remove(requestId);
}
```

### 3. 内部事件监听器

`EventCoordinator` 在初始化时会创建一个内部事件监听器，用于监听所有响应事件（事件类型以 `response.` 开头）：

```dart
// 在 EventCoordinator 构造函数中
_eventManager.addListener(_handleEvent);

// 事件处理方法
void _handleEvent(Event event) {
  if (event.eventType.startsWith('response.')) {
    final requestId = event.data['requestId'];
    if (requestId != null && _eventCompleters.containsKey(requestId)) {
      _eventCompleters[requestId]!.complete(event.data);
      _eventCompleters.remove(requestId);
    }
  }
}
```

### 4. 响应事件的匹配与处理

当响应方调用 `EventCoordinator.sendResponse()` 方法发送响应时，会创建一个响应事件，其类型为 `response.{requestId}`：

```dart
// 在 EventCoordinator.sendResponse() 方法中
final responseEvent = EventFactory.createGenericEvent(
  eventType: 'response.$requestId',
  source: source,
  data: {
    'requestId': requestId,
    'success': success,
    ...data,
    if (error != null) 'error': error,
  },
);

await _eventManager.publish(responseEvent);
```

`EventCoordinator` 的内部事件监听器会捕获这个响应事件，并根据其中的 `requestId` 找到对应的 `Completer`，然后使用响应数据完成它。

### 5. 完成 Completer 并返回响应数据

当 `Completer` 被完成时，`sendAndWait()` 方法的 `await completer.future` 会结束等待，并返回响应数据：

```dart
// 在 EventCoordinator._handleEvent() 方法中
_eventCompleters[requestId]!.complete(event.data);

// 在 EventCoordinator.sendAndWait() 方法中
return await completer.future;
```

## 代码示例

下面是一个完整的示例，展示了请求方如何发送请求并接收响应：

```dart
Future<void> sendRequestAndReceiveResponse() async {
  try {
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
  } catch (e) {
    if (e is TimeoutException) {
      print('请求超时');
    } else {
      print('请求失败：$e');
    }
  }
}
```

## 内部实现细节

### EventCoordinator 类的关键字段

```dart
class EventCoordinator {
  // 事件管理器，用于发布和调度事件
  final EventManager _eventManager;
  
  // 事件完成器映射表，用于存储请求 ID 到 Completer 的映射
  final Map<String, Completer<Map<String, dynamic>>> _eventCompleters = {};
  
  // 调试模式标志
  final bool _debugMode;
  
  // 构造函数
  EventCoordinator({
    required EventManager eventManager,
    bool debugMode = false,
  }) : _eventManager = eventManager,
       _debugMode = debugMode {
    // 添加事件监听器
    _eventManager.addListener(_handleEvent);
  }
  
  // 其他方法...
}
```

### sendAndWait 方法的完整实现

```dart
Future<Map<String, dynamic>> sendAndWait({
  required String eventType,
  required String source,
  required Map<String, dynamic> data,
  EventPriority priority = EventPriority.normal,
  Duration timeout = const Duration(seconds: 30),
}) async {
  // 生成请求 ID
  final requestId = '${eventType}_${DateTime.now().millisecondsSinceEpoch}';
  
  // 创建 Completer
  final completer = Completer<Map<String, dynamic>>();
  _eventCompleters[requestId] = completer;
  
  // 创建请求事件
  final requestEvent = EventFactory.createGenericEvent(
    eventType: eventType,
    source: source,
    data: {
      'requestId': requestId,
      ...data,
    },
    priority: priority,
  );
  
  // 发布请求事件
  await _eventManager.publish(requestEvent);
  
  if (_debugMode) {
    print('EventCoordinator: 已发送请求 $requestId');
  }
  
  // 设置超时
  Timer? timeoutTimer;
  timeoutTimer = Timer(timeout, () {
    if (_eventCompleters.containsKey(requestId)) {
      if (_debugMode) {
        print('EventCoordinator: 请求 $requestId 超时');
      }
      _eventCompleters[requestId]!.completeError(
        TimeoutException('Request timed out after ${timeout.inSeconds} seconds'),
      );
      _eventCompleters.remove(requestId);
    }
  });
  
  // 等待响应
  try {
    return await completer.future;
  } finally {
    timeoutTimer.cancel();
    _eventCompleters.remove(requestId);
  }
}
```

### _handleEvent 方法的完整实现

```dart
void _handleEvent(Event event) {
  // 检查是否是响应事件
  if (event.eventType.startsWith('response.')) {
    final requestId = event.data['requestId'];
    if (requestId != null && _eventCompleters.containsKey(requestId)) {
      if (_debugMode) {
        print('EventCoordinator: 收到响应 $requestId');
      }
      // 完成 Completer
      _eventCompleters[requestId]!.complete(event.data);
      // 移除 Completer
      _eventCompleters.remove(requestId);
    }
  }
}
```

## 总结

请求方接收响应消息的机制基于 Dart 的 `Completer` 和 `Future` API，结合事件监听器实现。这种机制允许请求方发送请求后异步等待响应，而不会阻塞主线程。

关键点：

1. 每个请求都有一个唯一的 `requestId`
2. 每个请求都对应一个 `Completer` 对象
3. 响应事件通过 `requestId` 与请求匹配
4. 内部事件监听器负责捕获响应事件并完成对应的 `Completer`
5. `sendAndWait()` 方法等待 `Completer` 完成并返回响应数据

这种机制使得请求-响应模式的通信变得简单而强大，特别适合跨仓库的异步通信场景。