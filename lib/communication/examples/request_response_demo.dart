import 'package:flutter/material.dart';
import '../communication_initializer.dart';
import 'usage_example.dart';

/// 请求-响应演示，展示如何在两个不同的页面之间进行通信
class RequestResponseDemo extends StatefulWidget {
  const RequestResponseDemo({Key? key}) : super(key: key);

  @override
  _RequestResponseDemoState createState() => _RequestResponseDemoState();
}

class _RequestResponseDemoState extends State<RequestResponseDemo> with SingleTickerProviderStateMixin {
  // Tab 控制器
  late TabController _tabController;
  
  // 通信初始化器
  final _communicationInitializer = CommunicationInitializer();
  
  @override
  void initState() {
    super.initState();
    
    // 初始化 Tab 控制器
    _tabController = TabController(length: 2, vsync: this);
    
    // 初始化通信架构
    _communicationInitializer.initialize(debugMode: true);
  }
  
  @override
  void dispose() {
    // 销毁 Tab 控制器
    _tabController.dispose();
    
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('请求-响应演示'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '请求端'),
            Tab(text: '响应端'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          // 请求端（使用 UsageExample）
          UsageExample(),

        ],
      ),
    );
  }
}