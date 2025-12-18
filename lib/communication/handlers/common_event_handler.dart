import 'dart:async';

import 'package:flutter/foundation.dart';


import '../event_dispatcher.dart';
import '../event_handler_base.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';

/// 公共事件处理器，用于处理公共事件,该handler仅在首页使用，
/// 如需多个地方使用请转移到
class CommonEventHandler extends EventHandlerBase {
  /// 构造函数
  CommonEventHandler({
    super.eventManager,
    super.debugMode,
  });
  
  @override
  void registerEventHandlers() {
    // 注册任务相关事件处理器
    registerHandler(EventTypes.customImageHead);
  }

  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('TaskEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.customImageHead:
        return _handleImageHeader(event);
      default:
        if (debugMode) {
          debugPrint('TaskEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 获取图片签名数据
  Future<EventHandlingResult> _handleImageHeader(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'];
      final taskData = event.data['taskData'];

      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('CommonEventHandler: Error handle Image Header event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }

}