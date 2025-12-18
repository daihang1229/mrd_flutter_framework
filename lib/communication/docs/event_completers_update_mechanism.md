# EventCompleters 更新机制详解

在我们的请求-响应通信架构中，`_eventCompleters` 是 `EventCoordinator` 类中的一个关键字段，用于存储请求 ID 到 `Completer` 对象的映射。用户提出了一个很好的问题：除了初始化时添加事件监听器，`_eventCompleters` 是如何更新的？特别是新注册的事件是如何添加到这个映射表中的？

本文档详细解释了 `_eventCompleters` 的更新机制。

## _eventCompleters 的定义

首先，让我们看一下 `_eventCompleters` 在 `EventCoordinator` 类中的定义：

```dart
class EventCoordinator {
  // 事件完成器映射表，用于存储请求 ID 到 Completer 的映射
  final Map<String, Completer<Map<String, dynamic>>> _eventCompleters = {};
  
  // 其他字段和方法...
}
```

`_eventCompleters` 是一个映射表（Map），键是请求 ID（String），值是 `Completer<Map<String, dynamic>>` 对象。

## _eventCompleters 的更新时机

`_eventCompleters` 的更新主要发生在以下三个时机：

### 1. 发送请求时添加新的映射

当调用 `EventCoordinator.sendAndWait()` 方法发送请求时，会创建一个新的 `Completer` 对象，并将其添加到 `_eventCompleters` 映射表中：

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
  
  // 创建 Completer 并添加到 _eventCompleters 映射表中
  final completer = Completer<Map<String, dynamic>>();
  _eventCompleters[requestId] = completer;
  
  // 其他代码...
}
```

这是 `_eventCompleters` 更新的主要时机。每次调用 `sendAndWait()` 方法发送新请求时，都会创建一个新的 `Completer` 对象，并将其添加到 `_eventCompleters` 映射表中。

### 2. 接收响应时移除映射

当接收到响应事件并完成对应的 `Completer` 时，会从 `_eventCompleters` 映射表中移除对应的映射：

```dart
void _handleEvent(Event event) {
  if (event.eventType.startsWith('response.')) {
    final requestId = event.data['requestId'];
    if (requestId != null && _eventCompleters.containsKey(requestId)) {
      // 完成 Completer
      _eventCompleters[requestId]!.complete(event.data);
      
      // 从 _eventCompleters 映射表中移除映射
      _eventCompleters.remove(requestId);
    }
  }
}
```

### 3. 请求超时时移除映射

当请求超时时，也会从 `_eventCompleters` 映射表中移除对应的映射：

```dart
// 设置超时
Timer? timeoutTimer;
timeoutTimer = Timer(timeout, () {
  if (_eventCompleters.containsKey(requestId)) {
    // 完成 Completer（带错误）
    _eventCompleters[requestId]!.completeError(
      TimeoutException('Request timed out after ${timeout.inSeconds} seconds'),
    );
    
    // 从 _eventCompleters 映射表中移除映射
    _eventCompleters.remove(requestId);
  }
});
```

### 4. 请求完成后清理映射

无论请求是成功完成还是超时，都会在 `sendAndWait()` 方法的 `finally` 块中清理 `_eventCompleters` 映射表：

```dart
try {
  return await completer.future;
} finally {
  timeoutTimer?.cancel();
  
  // 从 _eventCompleters 映射表中移除映射
  _eventCompleters.remove(requestId);
}
```

## 事件监听器与 _eventCompleters 的关系

用户提到的"初始化会添加监听"是指 `EventCoordinator` 在构造函数中添加了一个事件监听器：

```dart
EventCoordinator({
  required EventManager eventManager,
  bool debugMode = false,
}) : _eventManager = eventManager,
     _debugMode = debugMode {
  // 添加事件监听器
  _eventManager.addListener(_handleEvent);
}
```

这个监听器（`_handleEvent` 方法）负责监听所有事件，但只对响应事件（事件类型以 `response.` 开头）进行特殊处理。当接收到响应事件时，它会根据事件中的 `requestId` 找到对应的 `Completer`，并使用响应数据完成它。

重要的是要理解，这个监听器不是用来更新 `_eventCompleters` 映射表的，而是用来处理响应事件的。`_eventCompleters` 映射表的更新是在 `sendAndWait()` 方法中完成的，如上所述。

## 新注册事件的处理流程

当你注册一个新的事件（例如，通过 `EventListener.listen()` 方法）时，这与 `_eventCompleters` 没有直接关系。`_eventCompleters` 只用于存储请求 ID 到 `Completer` 的映射，用于请求-响应模式的通信。

新注册的事件监听器是添加到 `EventManager` 中的，而不是 `EventCoordinator` 中。`EventCoordinator` 只是使用 `EventManager` 来发布和监听事件。

例如，当你注册一个新的事件监听器时：

```dart
eventListener.listen(
  'request.getRoute',
  (event) async {
    // 处理请求...
  },
);
```

这个监听器会被添加到 `EventManager` 中，而不是 `EventCoordinator` 中。当有匹配的事件发布时，`EventManager` 会调用这个监听器。

## 总结

`_eventCompleters` 的更新机制可以总结如下：

1. **添加映射**：在 `sendAndWait()` 方法中，为每个新请求创建一个 `Completer` 对象，并将其添加到 `_eventCompleters` 映射表中。
2. **移除映射**：在以下三种情况下移除映射：
   - 接收到响应事件并完成对应的 `Completer` 时
   - 请求超时时
   - 请求完成后（无论成功还是失败）

事件监听器（`_handleEvent` 方法）不是用来更新 `_eventCompleters` 映射表的，而是用来处理响应事件的。它会根据响应事件中的 `requestId` 找到对应的 `Completer`，并使用响应数据完成它。

新注册的事件监听器是添加到 `EventManager` 中的，而不是 `EventCoordinator` 中。`EventCoordinator` 只是使用 `EventManager` 来发布和监听事件。