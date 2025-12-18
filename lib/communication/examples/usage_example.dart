
import 'package:flutter/material.dart';
import '../communication_initializer.dart';
import '../events/event_definitions.dart';

/// 使用示例，展示如何在应用程序中使用通信架构
class UsageExample extends StatefulWidget {
  const UsageExample({Key? key}) : super(key: key);

  @override
  _UsageExampleState createState() => _UsageExampleState();
}

class _UsageExampleState extends State<UsageExample> {
  // 通信初始化器
  final _communicationInitializer = CommunicationInitializer();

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
  

  
  /// 使用事件协调器发送请求并等待响应
  Future<void> _sendRequestAndWait() async {
    try {
      _addLog('正在发送路线计算请求...');

    } catch (e) {
      _addLog('请求失败：$e');
    }
  }
  
  @override
  void dispose() {
    // 销毁事件监听器
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('通信架构示例'),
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

                ElevatedButton(
                  onPressed: _sendRequestAndWait,
                  child: const Text('请求路线计算'),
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