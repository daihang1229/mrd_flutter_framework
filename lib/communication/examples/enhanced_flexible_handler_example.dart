import 'package:flutter/material.dart';

import '../communication_initializer.dart';
import '../event_dispatcher.dart';
import '../event_manager.dart';
import '../events/event_definitions.dart';
import '../handlers/flexible_event_handler.dart';

/// 增强型灵活处理器示例
///
/// 本示例展示如何创建一个可以同时处理公共事件和自定义事件的灵活处理器
class EnhancedFlexibleHandlerExample extends StatefulWidget {
  const EnhancedFlexibleHandlerExample({Key? key}) : super(key: key);

  @override
  _EnhancedFlexibleHandlerExampleState createState() => _EnhancedFlexibleHandlerExampleState();
}

class _EnhancedFlexibleHandlerExampleState extends State<EnhancedFlexibleHandlerExample> {
  // 通信初始化器
  final _communicationInitializer = CommunicationInitializer();

  // 日志信息
  final List<String> _logs = [];

  // 处理器
  late final CustomFlexibleEventHandler _flexibleHandler;

  @override
  void initState() {
    super.initState();

    // 初始化通信架构
    _communicationInitializer.initialize(debugMode: true);

    // 创建增强型灵活处理器
    _flexibleHandler = CustomFlexibleEventHandler(
      eventManager: _communicationInitializer.eventManager,
      debugMode: true,
      onLog: _addLog,
    );

    // 在不同地方注册自定义事件处理逻辑

    // 位置记录处理 - 用于记录位置历史
    _flexibleHandler.registerEventHandlerWithCallback(
      EventTypes.mapLocationChanged,
      (event) async {
        try {
          final latitude = event.data['latitude'] as double;
          final longitude = event.data['longitude'] as double;

          // 记录位置变化
          _addLog('自定义处理 - 位置记录: 位置已更新 ($latitude, $longitude)');

          // 这里可以进行位置记录相关的处理，例如：
          // - 更新用户位置历史记录
          // - 计算移动距离
          // - 检查是否进入特定区域

          return EventHandlingResult.success;
        } catch (e) {
          _addLog('自定义处理 - 位置记录: 处理位置变更事件失败 - $e');
          return EventHandlingResult.failure;
        }
      },
    );

    // 地图更新处理 - 用于更新地图显示
    _flexibleHandler.registerEventHandlerWithCallback(
      EventTypes.mapLocationChanged,
      (event) async {
        try {
          final latitude = event.data['latitude'] as double;
          final longitude = event.data['longitude'] as double;

          // 记录地图更新
          _addLog('自定义处理 - 地图更新: 地图已更新到位置 ($latitude, $longitude)');

          // 这里可以进行地图更新相关的处理，例如：
          // - 更新地图中心点
          // - 显示位置标记
          // - 计算周边兴趣点

          return EventHandlingResult.success;
        } catch (e) {
          _addLog('自定义处理 - 地图更新: 处理位置变更事件失败 - $e');
          return EventHandlingResult.failure;
        }
      },
    );
  }

  @override
  void dispose() {
    // 销毁处理器
    _flexibleHandler.dispose();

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
  Future<void> _sendTaskUpdate() async {
    try {
      // 模拟任务数据
      final taskId = 'task_${DateTime.now().millisecondsSinceEpoch}';
      final taskData = {
        'status': '进行中',
        'progress': 50,
        'updatedAt': DateTime.now().toString(),
      };

      // 创建事件
      final event = EventFactory.createMapLocationChangedEvent(
          source: EventSources.individualDriver, latitude: 11, longitude: 11);

      // 发布事件
      await _communicationInitializer.eventManager.publish(event);

      _addLog('已发送任务更新事件');
    } catch (e) {
      _addLog('发送任务更新事件失败：$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('增强型灵活处理器示例'),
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

/// 自定义灵活事件处理器
///
/// 同时处理公共事件和自定义事件
class CustomFlexibleEventHandler extends FlexibleEventHandler {
  // 日志回调
  final Function(String log)? onLog;

  /// 构造函数
  CustomFlexibleEventHandler({
    super.eventManager,
    super.debugMode,
    this.onLog,
  }) ;

  @override
  void registerEventHandlers() {

  }
  @override
  Future<EventHandlingResult> handleCommonEvent(BaseEvent event) async {
    // 处理公共事件
    switch (event.eventType) {

      default:
        _handleTaskUpdated(event);
        return EventHandlingResult.ignored;
    }
  }

  /// 处理任务更新事件
  Future<EventHandlingResult> _handleTaskUpdated(BaseEvent event) async {
    try {
      final taskId = event.data['taskId'] as String;
      final taskData = event.data['taskData'] as Map<String, dynamic>;

      // 记录任务更新
      onLog?.call('公共处理 - 任务更新: 任务已更新 - $taskId, 状态: ${taskData['status']}');

      // 这里可以进行任务相关的处理，例如：
      // - 更新任务状态
      // - 触发后续流程

      return EventHandlingResult.success;
    } catch (e) {
      onLog?.call('公共处理 - 任务更新: 处理任务更新事件失败 - $e');
      return EventHandlingResult.failure;
    }
  }


}
