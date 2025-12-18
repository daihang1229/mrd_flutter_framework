import 'package:flutter/material.dart';
import '../communication_initializer.dart';
import '../event_dispatcher.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';
import '../event_handler_base.dart';

/// 地图事件处理器示例
class MapEventHandlerExample extends EventHandlerBase {
  // 位置更新回调
  final Function(double latitude, double longitude)? onLocationChanged;
  
  // 标记选择回调
  final Function(String markerId)? onMarkerSelected;
  
  // 路线计算回调
  final Function(Map<String, dynamic> startPoint, Map<String, dynamic> endPoint, List<dynamic> routePoints)? onRouteCalculated;
  
  /// 构造函数
  MapEventHandlerExample({
    EventManager? eventManager,
    bool debugMode = false,
    this.onLocationChanged,
    this.onMarkerSelected,
    this.onRouteCalculated,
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
      debugPrint('MapEventHandlerExample: Handling event - ${event.toString()}');
    }
    
    switch (event.eventType) {
      case EventTypes.mapLocationChanged:
        return _handleLocationChanged(event);

      default:
        if (debugMode) {
          debugPrint('MapEventHandlerExample: Unknown event type - ${event.eventType}');
        }
        return EventHandlingResult.ignored;
    }
  }
  
  /// 处理位置变更事件
  Future<EventHandlingResult> _handleLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;
      
      // 调用回调函数
      onLocationChanged?.call(latitude, longitude);
      
      if (debugMode) {
        debugPrint('MapEventHandlerExample: Location changed to ($latitude, $longitude)');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandlerExample: Error handling location changed event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  /// 处理标记选择事件
  Future<EventHandlingResult> _handleMarkerSelected(BaseEvent event) async {
    try {
      final markerId = event.data['markerId'] as String;
      
      // 调用回调函数
      onMarkerSelected?.call(markerId);
      
      if (debugMode) {
        debugPrint('MapEventHandlerExample: Marker selected - $markerId');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandlerExample: Error handling marker selected event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
  
  /// 处理路线计算事件
  Future<EventHandlingResult> _handleRouteCalculated(BaseEvent event) async {
    try {
      final startPoint = event.data['startPoint'] as Map<String, dynamic>;
      final endPoint = event.data['endPoint'] as Map<String, dynamic>;
      final routePoints = event.data['routePoints'] as List<dynamic>;
      
      // 调用回调函数
      onRouteCalculated?.call(startPoint, endPoint, routePoints);
      
      if (debugMode) {
        debugPrint('MapEventHandlerExample: Route calculated from $startPoint to $endPoint');
      }
      
      return EventHandlingResult.success;
    } catch (e, stackTrace) {
      debugPrint('MapEventHandlerExample: Error handling route calculated event');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return EventHandlingResult.failure;
    }
  }
}



/// 使用示例，展示如何在应用程序中使用 EventHandler 替代 EventListener
class HandlerUsageExample extends StatefulWidget {
  const HandlerUsageExample({Key? key}) : super(key: key);

  @override
  _HandlerUsageExampleState createState() => _HandlerUsageExampleState();
}

class _HandlerUsageExampleState extends State<HandlerUsageExample> {
  // 通信初始化器
  final _communicationInitializer = CommunicationInitializer();
  
  // 事件处理器
  late final MapEventHandlerExample _mapEventHandler;

  // 位置信息
  double _latitude = 0.0;
  double _longitude = 0.0;
  
  // 任务信息
  String _taskId = '';
  String _taskStatus = '';
  
  // 日志信息
  final List<String> _logs = [];
  
  @override
  void initState() {
    super.initState();
    
    // 初始化通信架构
    _communicationInitializer.initialize(debugMode: true);
    
    // 创建地图事件处理器
    _mapEventHandler = MapEventHandlerExample(
      eventManager: _communicationInitializer.eventManager,
      debugMode: true,
      onLocationChanged: (latitude, longitude) {
        setState(() {
          _latitude = latitude;
          _longitude = longitude;
          _addLog('地图位置已更新：($_latitude, $_longitude)');
        });
      },
      onMarkerSelected: (markerId) {
        _addLog('标记已选择：$markerId');
      },
      onRouteCalculated: (startPoint, endPoint, routePoints) {
        _addLog('路线已计算：从 $startPoint 到 $endPoint');
      },
    );
    

  }
  
  /// 添加日志
  void _addLog(String log) {
    setState(() {
      _logs.add('${DateTime.now().toString().substring(11, 19)} - $log');
      if (_logs.length > 20) {
        _logs.removeAt(0);
      }
    });
  }
  
  /// 发送位置更新事件
  Future<void> _sendLocationUpdate() async {
    try {
      // 模拟位置数据
      final latitude = 39.9042 + (DateTime.now().millisecondsSinceEpoch % 100) / 10000;
      final longitude = 116.4074 + (DateTime.now().millisecondsSinceEpoch % 100) / 10000;
      
      // 创建事件
      final event = EventFactory.createMapLocationChangedEvent(
        source: EventSources.individualDriver,
        latitude: latitude,
        longitude: longitude,
        accuracy: 10.0,
      );
      
      // 发布事件
      await _communicationInitializer.eventManager.publish(event);
      
      _addLog('已发送位置更新事件');
    } catch (e) {
      _addLog('发送位置更新事件失败：$e');
    }
  }
  

  

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EventHandler 使用示例'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 位置信息
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('位置信息', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('纬度：$_latitude'),
                    Text('经度：$_longitude'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 任务信息
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('任务信息', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('任务 ID：$_taskId'),
                    Text('任务状态：$_taskStatus'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 操作按钮
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _sendLocationUpdate,
                  child: const Text('发送位置更新'),
                ),

              ],
            ),
            const SizedBox(height: 16),
            
            // 日志信息
            const Text('日志信息', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: ListView.builder(
                  itemCount: _logs.length,
                  itemBuilder: (context, index) {
                    return Text(_logs[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}