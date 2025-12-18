import 'package:flutter/material.dart';

import '../communication_initializer.dart';
import '../event_dispatcher.dart';
import '../event_handler_base.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';

/// 多处理器注册示例
///
/// 本示例展示如何在多个地方注册并处理同一类型的事件
class MultiHandlerExample extends StatefulWidget {
  const MultiHandlerExample({Key? key}) : super(key: key);

  @override
  _MultiHandlerExampleState createState() => _MultiHandlerExampleState();
}

class _MultiHandlerExampleState extends State<MultiHandlerExample> {
  // 通信初始化器
  final _communicationInitializer = CommunicationInitializer();

  // 日志信息
  final List<String> _logs = [];

  // 处理器列表
  late final List<EventHandlerBase> _handlers;

  @override
  void initState() {
    super.initState();

    // 初始化通信架构
    _communicationInitializer.initialize(debugMode: true);

    // 创建多个处理器
    _handlers = [
      // 位置处理器 - 处理位置变更事件
      LocationHandler(
        eventManager: _communicationInitializer.eventManager,
        debugMode: true,
        onLog: _addLog,
      ),

      // 地图处理器 - 也处理位置变更事件，但关注不同的方面
      MapHandler(
        eventManager: _communicationInitializer.eventManager,
        debugMode: true,
        onLog: _addLog,
      ),
    ];
  }

  @override
  void dispose() {
    // 销毁所有处理器
    for (final handler in _handlers) {
      handler.dispose();
    }

    super.dispose();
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

  /// 发送任务更新事件
  Future<void> _sendTaskUpdate() async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('多处理器注册示例'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 操作按钮
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _sendLocationUpdate,
                  child: const Text('发送位置更新'),
                ),
                ElevatedButton(
                  onPressed: _sendTaskUpdate,
                  child: const Text('发送任务更新'),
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

/// 位置处理器
///
/// 处理位置变更事件，关注位置的变化
class LocationHandler extends EventHandlerBase {
  // 日志回调
  final Function(String log)? onLog;

  /// 构造函数
  LocationHandler({
    EventManager? eventManager,
    bool debugMode = false,
    this.onLog,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );

  @override
  void registerEventHandlers() {
    // 注册位置变更事件处理器
    registerHandler(EventTypes.mapLocationChanged);
  }

  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }

  /// 处理位置变更事件
  Future<EventHandlingResult> _handleLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;

      // 记录位置变化
      onLog?.call('LocationHandler: 位置已更新 ($latitude, $longitude)');

      // 这里可以进行位置相关的处理，例如：
      // - 更新用户位置记录
      // - 计算移动距离
      // - 检查是否进入特定区域

      return EventHandlingResult.success;
    } catch (e) {
      onLog?.call('LocationHandler: 处理位置变更事件失败 - $e');
      return EventHandlingResult.failure;
    }
  }
}

/// 地图处理器
///
/// 处理位置变更事件，关注地图的更新
class MapHandler extends EventHandlerBase {
  // 日志回调
  final Function(String log)? onLog;

  /// 构造函数
  MapHandler({
    EventManager? eventManager,
    bool debugMode = false,
    this.onLog,
  }) : super(
          eventManager: eventManager,
          debugMode: debugMode,
        );

  @override
  void registerEventHandlers() {
    // 注册位置变更事件处理器
    registerHandler(EventTypes.mapLocationChanged);
  }

  @override
  Future<EventHandlingResult> handleEvent(BaseEvent event) async {
    if (event.eventType == EventTypes.mapLocationChanged) {
      return _handleLocationChanged(event);
    }
    return EventHandlingResult.ignored;
  }

  /// 处理位置变更事件
  Future<EventHandlingResult> _handleLocationChanged(BaseEvent event) async {
    try {
      final latitude = event.data['latitude'] as double;
      final longitude = event.data['longitude'] as double;

      // 记录地图更新
      onLog?.call('MapHandler: 地图已更新到位置 ($latitude, $longitude)');

      // 这里可以进行地图相关的处理，例如：
      // - 更新地图中心点
      // - 显示位置标记
      // - 计算周边兴趣点

      return EventHandlingResult.success;
    } catch (e) {
      onLog?.call('MapHandler: 处理位置变更事件失败 - $e');
      return EventHandlingResult.failure;
    }
  }
}
