# 请求-响应模式使用指南

本指南详细介绍了如何使用 EventCoordinator 实现请求-响应模式的通信，特别是在 individual_driver 和 map_task_mode 两个仓库之间。

## 概述

请求-响应模式是一种双向通信模式，其中一方发送请求，另一方接收请求并发送响应。这种模式在需要获取远程数据或调用远程功能时非常有用。

在我们的架构中，请求-响应模式由 EventCoordinator 组件实现，它建立在 EventManager 之上，提供了更高级的通信功能。

## 核心组件

1. **EventCoordinator**：管理请求-响应模式的核心组件，提供发送请求和等待响应的功能
2. **EventListener**：监听特定类型的事件，用于接收请求
3. **EventManager**：底层事件管理器，负责事件的发布和调度

## 请求-响应流程

请求-响应模式的通信流程如下：

1. **发送请求**：请求方使用 EventCoordinator.sendAndWait() 方法发送请求事件
2. **接收请求**：响应方使用 EventListener.listen() 方法监听请求事件
3. **处理请求**：响应方处理请求并准备响应数据
4. **发送响应**：响应方使用 EventCoordinator.sendResponse() 方法发送响应事件
5. **接收响应**：请求方的 sendAndWait() 方法返回响应数据

```mermaid
sequenceDiagram
    participant Requester as 请求方 (individual_driver)
    participant EC1 as EventCoordinator (请求方)
    participant EM as EventManager
    participant EL as EventListener (响应方)
    participant EC2 as EventCoordinator (响应方)
    participant Responder as 响应方 (map_task_mode)
    
    Requester->>EC1: 1. sendAndWait()
    EC1->>EM: 2. publish(requestEvent)
    EM-->>EL: 3. 通知事件
    EL->>Responder: 4. 回调处理函数
    Responder->>EC2: 5. sendResponse()
    EC2->>EM: 6. publish(responseEvent)
    EM-->>EC1: 7. 通知事件
    EC1->>Requester: 8. 返回响应数据
```

## 请求方实现

### 1. 初始化通信架构

```dart
// 创建通信初始化器
final communicationInitializer = CommunicationInitializer();

// 初始化通信架构
communicationInitializer.initialize(debugMode: true);
```

### 2. 发送请求并等待响应

```dart
Future<void> sendRequestAndWait() async {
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
    print('请求失败：$e');
  }
}
```

## 响应方实现

### 1. 初始化通信架构

```dart
// 创建通信初始化器
final communicationInitializer = CommunicationInitializer();

// 初始化通信架构
communicationInitializer.initialize(debugMode: true);

// 创建事件监听器
final eventListener = EventListener(
  eventManager: communicationInitializer.eventManager,
  debugMode: true,
);
```

### 2. 监听请求事件

```dart
// 监听路线计算请求事件
eventListener.listen(
  'request.getRoute',
  (event) async {
    print('收到路线计算请求：${event.eventId}');
    
    // 提取请求数据
    final startPoint = event.data['startPoint'] as Map<String, dynamic>;
    final endPoint = event.data['endPoint'] as Map<String, dynamic>;
    final requestId = event.data['requestId'] as String;
    
    // 处理请求
    await processRouteRequest(requestId, startPoint, endPoint);
  },
);
```

### 3. 处理请求并发送响应

```dart
Future<void> processRouteRequest(
  String requestId,
  Map<String, dynamic> startPoint,
  Map<String, dynamic> endPoint,
) async {
  try {
    // 处理请求逻辑
    final startLat = startPoint['lat'] as double;
    final startLng = startPoint['lng'] as double;
    final endLat = endPoint['lat'] as double;
    final endLng = endPoint['lng'] as double;
    
    // 计算距离和时间（示例）
    final distance = calculateDistance(startLat, startLng, endLat, endLng);
    final duration = (distance / 50).round(); // 假设平均速度 50 m/s
    
    // 准备响应数据
    final responseData = {
      'distance': distance,
      'duration': duration,
      'routePoints': [
        {'lat': startLat, 'lng': startLng},
        {'lat': (startLat + endLat) / 2, 'lng': (startLng + endLng) / 2},
        {'lat': endLat, 'lng': endLng},
      ],
    };
    
    // 发送成功响应
    await communicationInitializer.eventCoordinator.sendResponse(
      requestId: requestId,
      success: true,
      data: responseData,
    );
    
    print('已发送路线计算响应');
  } catch (e) {
    // 发送错误响应
    await communicationInitializer.eventCoordinator.sendResponse(
      requestId: requestId,
      success: false,
      data: {'message': '路线计算失败'},
      error: e.toString(),
    );
    
    print('发送错误响应：$e');
  }
}
```

## 超时处理

EventCoordinator 的 sendAndWait 方法支持超时处理，可以通过 timeout 参数指定超时时间：

```dart
final result = await communicationInitializer.eventCoordinator.sendAndWait(
  eventType: 'request.getRoute',
  source: EventSources.individualDriver,
  data: {
    'startPoint': {'lat': 39.9042, 'lng': 116.4074},
    'endPoint': {'lat': 31.2304, 'lng': 121.4737},
  },
  timeout: const Duration(seconds: 10), // 10 秒超时
);
```

如果在指定的超时时间内没有收到响应，sendAndWait 方法会抛出 TimeoutException 异常。

## 错误处理

### 请求方错误处理

```dart
try {
  final result = await communicationInitializer.eventCoordinator.sendAndWait(
    eventType: 'request.getRoute',
    source: EventSources.individualDriver,
    data: routeData,
    timeout: const Duration(seconds: 10),
  );
  
  // 处理响应
  // ...
} catch (e) {
  if (e is TimeoutException) {
    print('请求超时');
  } else {
    print('请求失败：$e');
  }
}
```

### 响应方错误处理

```dart
try {
  // 处理请求逻辑
  // ...
  
  // 发送成功响应
  await communicationInitializer.eventCoordinator.sendResponse(
    requestId: requestId,
    success: true,
    data: responseData,
  );
} catch (e) {
  // 发送错误响应
  await communicationInitializer.eventCoordinator.sendResponse(
    requestId: requestId,
    success: false,
    data: {'message': '处理请求失败'},
    error: e.toString(),
  );
}
```

## 最佳实践

1. **请求类型命名约定**：请求事件类型应以 `request.` 前缀开头，例如 `request.getRoute`
2. **响应类型命名约定**：响应事件类型会自动生成，格式为 `response.{requestId}`
3. **请求数据结构**：请求数据应包含所有必要的参数，以便响应方能够处理请求
4. **响应数据结构**：响应数据应包含 `success` 字段，表示请求是否成功处理
5. **错误处理**：响应方应始终发送响应，即使处理请求失败
6. **超时设置**：根据请求的复杂度设置合理的超时时间
7. **资源清理**：不再需要的事件监听器应及时销毁，以避免内存泄漏

## 跨仓库通信示例

### individual_driver 仓库（请求方）

```dart
// 发送请求到 map_task_mode 仓库
Future<Map<String, dynamic>> getRouteFromMapTaskMode(
  double startLat,
  double startLng,
  double endLat,
  double endLng,
) async {
  try {
    final result = await communicationInitializer.eventCoordinator.sendAndWait(
      eventType: 'request.getRoute',
      source: EventSources.individualDriver,
      data: {
        'startPoint': {'lat': startLat, 'lng': startLng},
        'endPoint': {'lat': endLat, 'lng': endLng},
      },
      timeout: const Duration(seconds: 10),
    );
    
    return result;
  } catch (e) {
    print('获取路线失败：$e');
    rethrow;
  }
}
```

### map_task_mode 仓库（响应方）

```dart
// 监听来自 individual_driver 仓库的请求
void listenToIndividualDriverRequests() {
  // 监听路线计算请求
  eventListener.listen(
    'request.getRoute',
    (event) async {
      if (event.source == EventSources.individualDriver) {
        final startPoint = event.data['startPoint'] as Map<String, dynamic>;
        final endPoint = event.data['endPoint'] as Map<String, dynamic>;
        final requestId = event.data['requestId'] as String;
        
        await processRouteRequest(requestId, startPoint, endPoint);
      }
    },
  );
}
```

## 总结

EventCoordinator 的请求-响应模式提供了一种强大的方式来实现跨仓库的双向通信。通过使用 sendAndWait 和 sendResponse 方法，可以轻松实现请求方和响应方之间的通信，而无需直接依赖对方的代码。

这种模式特别适合以下场景：

1. **远程数据获取**：从另一个仓库获取数据
2. **远程功能调用**：调用另一个仓库中的功能
3. **异步操作协调**：协调多个异步操作
4. **跨仓库状态同步**：同步两个仓库之间的状态

通过遵循本指南中的最佳实践，可以构建可靠、可维护的跨仓库通信机制。