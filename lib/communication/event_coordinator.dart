import 'dart:async';

import 'package:flutter/foundation.dart';

import 'event_manager.dart';
import 'events/event_definitions.dart';

/// 事件状态
enum EventState {
  pending,
  processing,
  completed,
  failed,
  cancelled,
}

/// 事件协调器，用于管理特定类型事件的完整生命周期
class EventCoordinator {
  // 事件管理器
  final EventManager _eventManager;

  // 事件状态映射，按事件 ID 分组
  final Map<String, EventState> _eventStates = {};

  // 事件数据映射，按事件 ID 分组
  final Map<String, Map<String, dynamic>> _eventData = {};

  // 事件完成回调映射，按事件 ID 分组
  final Map<String, Completer<Map<String, dynamic>>> _eventCompleters = {};

  // 事件订阅
  final Map<String, StreamSubscription<BaseEvent>> _subscriptions = {};

  // 调试模式标志
  bool _debugMode = false;

  /// 构造函数
  EventCoordinator({
    EventManager? eventManager,
    bool debugMode = false,
  })  : _eventManager = eventManager ?? EventManager(),
        _debugMode = debugMode {
    _initialize();
  }

  /// 初始化
  void _initialize() {
    // 订阅所有事件
    _subscriptions['*'] = _eventManager.subscribeToAll(_handleEvent);

    if (_debugMode) {
      debugPrint('EventCoordinator: Initialized');
    }
  }

  /// 设置调试模式
  set debugMode(bool value) {
    _debugMode = value;
  }

  /// 获取调试模式状态
  bool get debugMode => _debugMode;

  /// 处理事件
  void _handleEvent(BaseEvent event) {
    if (_debugMode) {
      debugPrint('EventCoordinator: Handling event - ${event.toString()}');
    }

    final eventId = event.eventId;

    // 如果是响应事件，处理完成逻辑
    if (event.eventType.startsWith('response.')) {
      final requestId = event.data['requestId'];
      if (requestId != null && _eventCompleters.containsKey(requestId)) {
        if (event.data['success'] == true) {
          _eventStates[requestId] = EventState.completed;
          _eventCompleters[requestId]!.complete(event.data);
        } else {
          _eventStates[requestId] = EventState.failed;
          _eventCompleters[requestId]!.completeError(
            event.data['error'] ?? 'Unknown error',
          );
        }

        // 清理资源
        _eventCompleters.remove(requestId);
      }
    }

    // 更新事件数据
    _eventData[eventId] = Map.from(event.data);
  }

  /// 发送事件并等待响应
  Future<Map<String, dynamic>> sendAndWait({
    required GenericEvent event,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final eventId = event.eventId;

    // 创建完成器
    final completer = Completer<Map<String, dynamic>>();
    _eventCompleters[eventId] = completer;

    // 设置事件状态
    _eventStates[eventId] = EventState.pending;

    // 发布事件
    await _eventManager.publish(event);

    if (_debugMode) {
      debugPrint('EventCoordinator: Sent event - ${event.toString()}');
    }

    // 设置超时
    Timer(timeout, () {
      if (!completer.isCompleted) {
        _eventStates[eventId] = EventState.failed;
        completer.completeError('Timeout waiting for response');
        _eventCompleters.remove(eventId);

        if (_debugMode) {
          debugPrint('EventCoordinator: Timeout waiting for response to event - $eventId');
        }
      }
    });

    // 等待响应
    try {
      _eventStates[eventId] = EventState.processing;
      final result = await completer.future;
      return result;
    } catch (e) {
      if (_debugMode) {
        debugPrint('EventCoordinator: Error waiting for response to event - $eventId');
        debugPrint('Error: $e');
      }
      rethrow;
    }
  }

  /// 发送响应事件
  Future<void> sendResponse({
    required String requestId,
    required bool success,
    required Map<String, dynamic> data,
    String? error,
  }) async {
    final responseData = Map<String, dynamic>.from(data);
    responseData['requestId'] = requestId;
    responseData['success'] = success;

    if (error != null) {
      responseData['error'] = error;
    }

    final event = EventFactory.createGenericEvent(
      eventType: 'response.${requestId}',
      source: EventSources.individualDriver,
      data: responseData,
    );

    await _eventManager.publish(event);

    if (_debugMode) {
      debugPrint('EventCoordinator: Sent response event - ${event.toString()}');
    }
  }

  /// 获取事件状态
  EventState? getEventState(String eventId) {
    return _eventStates[eventId];
  }

  /// 获取事件数据
  Map<String, dynamic>? getEventData(String eventId) {
    return _eventData[eventId];
  }

  /// 取消事件
  void cancelEvent(String eventId) {
    if (_eventCompleters.containsKey(eventId)) {
      _eventStates[eventId] = EventState.cancelled;
      _eventCompleters[eventId]!.completeError('Event cancelled');
      _eventCompleters.remove(eventId);

      if (_debugMode) {
        debugPrint('EventCoordinator: Cancelled event - $eventId');
      }
    }
  }

  /// 清理过期事件
  void cleanupEvents() {
    final now = DateTime.now();
    final expiredIds = <String>[];

    // 查找过期的事件
    for (final entry in _eventData.entries) {
      final eventId = entry.key;
      final eventData = entry.value;

      if (eventData.containsKey('timestamp')) {
        final timestamp = eventData['timestamp'];
        if (timestamp is int) {
          final eventTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
          if (now.difference(eventTime).inHours > 24) {
            expiredIds.add(eventId);
          }
        }
      }
    }

    // 清理过期事件
    for (final eventId in expiredIds) {
      _eventStates.remove(eventId);
      _eventData.remove(eventId);

      if (_debugMode) {
        debugPrint('EventCoordinator: Cleaned up expired event - $eventId');
      }
    }
  }

  /// 销毁协调器
  void dispose() {
    for (final subscription in _subscriptions.values) {
      subscription.cancel();
    }

    _subscriptions.clear();

    // 取消所有未完成的事件
    for (final entry in _eventCompleters.entries) {
      final eventId = entry.key;
      final completer = entry.value;

      if (!completer.isCompleted) {
        _eventStates[eventId] = EventState.cancelled;
        completer.completeError('Coordinator disposed');
      }
    }

    _eventCompleters.clear();

    if (_debugMode) {
      debugPrint('EventCoordinator: Disposed');
    }
  }
}
