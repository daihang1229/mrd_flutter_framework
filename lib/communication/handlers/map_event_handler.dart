import 'dart:async';

import 'package:flutter/foundation.dart';

import '../event_dispatcher.dart';
import '../event_handler_base.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';

/// 地图事件处理器，用于处理地图相关事件
class MapEventHandler extends EventHandlerBase {
  /// 构造函数
  MapEventHandler({
    EventManager? eventManager,
    bool debugMode = false,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );
  
  @override
  void registerEventHandlers() {
    // 注册地图相关事件处理器
    registerHandler(EventTypes.mapLocationChanged);
  }
  
  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (debugMode) {
      debugPrint('MapEventHandler: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.mapLocationChanged:
        return _handleLocationChanged(event);

      default:
        if (debugMode) {
          debugPrint('MapEventHandler: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 处理位置变更事件
  Future<EventHandlingResult> _handleLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;

      // 在这里处理位置变更逻辑
      // 例如：更新地图位置、通知其他组件等

      if (debugMode) {
        debugPrint('MapEventHandler: Location changed to ($latitude, $longitude)');
      }

      // 如果需要，可以发布其他事件
      // 例如：通知用户位置已更新
      final userLocationEvent = EventFactory.createGenericEvent(
        eventType: EventTypes.mapLocationChanged,
        source: EventSources.mapTaskMode,
        data: {
          'latitude': latitude,
          'longitude': longitude,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );

      await publishEvent(userLocationEvent);

      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandler: Error handling location changed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }

}