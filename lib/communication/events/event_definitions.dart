import 'package:flutter/foundation.dart';

/// 基础事件接口
abstract class BaseEvent {
  /// 事件唯一标识符
  String get eventId;
  
  /// 事件类型
  String get eventType;
  
  /// 事件发生时间
  DateTime get timestamp;
  
  /// 事件来源
  String get source;
  
  /// 事件数据
  Map<String, dynamic> get data;
  
  /// 事件优先级
  EventPriority get priority;
}

/// 事件优先级枚举
enum EventPriority {
  low,
  normal,
  high,
  critical
}

/// 通用事件实现
class GenericEvent implements BaseEvent {
  @override
  final String eventId;
  
  @override
  final String eventType;
  
  @override
  final DateTime timestamp;
  
  @override
  final String source;
  
  @override
  final Map<String, dynamic> data;
  
  @override
  final EventPriority priority;
  
  GenericEvent({
    required this.eventId,
    required this.eventType,
    required this.source,
    required this.data,
    DateTime? timestamp,
    this.priority = EventPriority.normal,
  }) : timestamp = timestamp ?? DateTime.now();
  
  /// 创建事件的副本，可以修改部分属性
  GenericEvent copyWith({
    String? eventId,
    String? eventType,
    DateTime? timestamp,
    String? source,
    Map<String, dynamic>? data,
    EventPriority? priority,
  }) {
    return GenericEvent(
      eventId: eventId ?? this.eventId,
      eventType: eventType ?? this.eventType,
      timestamp: timestamp ?? this.timestamp,
      source: source ?? this.source,
      data: data ?? Map.from(this.data),
      priority: priority ?? this.priority,
    );
  }
  
  @override
  String toString() {
    return 'GenericEvent{eventId: $eventId, eventType: $eventType, timestamp: $timestamp, '
           'source: $source, data: $data, priority: $priority}';
  }
}

/// 事件类型定义
class EventTypes {
  // 地图相关事件
  static const String mapLocationChanged = 'map.location.changed';

  // 任务相关事件
  static const String taskCreated = 'task.created';

  // 京驿首页
  static const String JyHomePage = 'custom.jy_home';


  // 京驿页面
  static const String JyPageRouter = 'custom.jy_page_router';

  // 旧版京驿个体任务
  static const String taskJyOld = 'task.jy_personal';

  // 京驿个体银行卡绑定查询
  static const String taskJyBankCheck = 'task.jy_bank_check';

  // 京驿个体 上传轨迹
  static const String taskJyUplinkAsyncBatch = 'task.jy_uplink_async_batch';

  // 自定义事件类型前缀
  static const String customPrefix = 'custom.';

  // 图片签名头部
  static const String customImageHead = 'imageHead';

}

/// 事件源定义
class EventSources {
  static const String individualDriver = 'individual_driver';
  static const String mapTaskMode = 'map_task_mode';
  static const String system = 'system';
}

/// 事件工厂，用于创建标准化的事件
class EventFactory {
  /// 创建地图位置变更事件
  static GenericEvent createMapLocationChangedEvent({
    required String source,
    required double latitude,
    required double longitude,
    double? accuracy,
    double? heading,
    double? speed,
    Map<String, dynamic>? additionalData,
  }) {
    final data = <String, dynamic>{
      'latitude': latitude,
      'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (heading != null) 'heading': heading,
      if (speed != null) 'speed': speed,
    };
    
    if (additionalData != null) {
      data.addAll(additionalData);
    }
    
    return GenericEvent(
      eventId: '${EventTypes.mapLocationChanged}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.mapLocationChanged,
      source: source,
      data: data,
    );
  }
  
  /// 创建图片头部event
  static GenericEvent createCustomImageHeaderEvent({
    required String source,
    required Map<String, dynamic> taskData,
    EventPriority priority = EventPriority.normal,
  }) {
    return GenericEvent(
      eventId: '${EventTypes.customImageHead}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.customImageHead,
      source: source,
      data: taskData,
      priority: priority,
    );
  }

  /// 创建返回个体京驿 首页
  static GenericEvent createJYHomeEvent() {
    return GenericEvent(
      eventId: '${EventTypes.JyHomePage}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.JyHomePage,
      source: EventSources.mapTaskMode,
      data: {
      },
    );
  }

  /// 打开京驿某个页面，page为路由
  static GenericEvent createJYPageRouterEvent(String page) {
    return GenericEvent(
      eventId: '${EventTypes.JyPageRouter}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.JyPageRouter,
      source: EventSources.mapTaskMode,
      data: {
        'page': page,
      },
    );
  }

  /// 创建返回个体京驿旧版event
  static GenericEvent createCustomJYTaskEvent(String transWorkCode ,int? payMode) {
    return GenericEvent(
      eventId: '${EventTypes.taskJyOld}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.taskJyOld,
      source: EventSources.mapTaskMode,
      data: {
        'transWorkCode': transWorkCode,
        'payMode': payMode,
      },
    );
  }

  /// 创建返回个体京驿上传轨迹event
  static GenericEvent createJYUplinkEvent(double lat ,double lng) {
    return GenericEvent(
      eventId: '${EventTypes.taskJyUplinkAsyncBatch}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.taskJyUplinkAsyncBatch,
      source: EventSources.mapTaskMode,
      data: {
        'lat': lat,
        'lng': lng,
      },
    );
  }

  /// 创建京驿支付方式Event
  static GenericEvent createJYBankCheckEvent() {
    return GenericEvent(
      eventId: '${EventTypes.taskJyBankCheck}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: EventTypes.taskJyBankCheck,
      source: EventSources.mapTaskMode,
      data: {},
    );
  }

  /// 创建通用事件
  static GenericEvent createGenericEvent({
    required String eventType,
    required String source,
    required Map<String, dynamic> data,
    EventPriority priority = EventPriority.normal,
  }) {
    return GenericEvent(
      eventId: '${eventType}_${DateTime.now().millisecondsSinceEpoch}',
      eventType: eventType,
      source: source,
      data: data,
      priority: priority,
    );
  }
}