import 'dart:async';

import 'package:flutter/foundation.dart';


import '../event_dispatcher.dart';
import '../event_handler_base.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';

/// 任务事件处理器，用于处理任务相关事件
class TaskEventHandler extends EventHandlerBase {
  /// 构造函数
  TaskEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册任务相关事件处理器
    registerHandler(EventTypes.taskCreated);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('TaskEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.taskCreated:
        return _handleTaskCreated(event);
      default:
        if (debugMode) {
          debugPrint('TaskEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 处理任务创建事件
  Future<EventHandlingResult> _handleTaskCreated(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'];
      final taskData = event.data['taskData'];
      
      // 在这里处理任务创建逻辑
      // 例如：保存任务数据、更新UI等
      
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

}