import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks_example/page/empty_widget.dart';
import 'page/getx_demo.dart';

///
/// 可在此处配置 demo 列表
///
/// demo 网格入口 顺序添加
///
final List<DemoEntry> demoEntries = [
  DemoEntry(
    title: 'httpDns设置',
    icon: Icons.security_rounded,
    builder: (context) => const HttpDnsSettingPage(),
  ),
  DemoEntry(
    title: 'GetX延迟释放测试',
    icon: Icons.ac_unit_outlined,
    builder: (context) => const GetXDemoPage(),
  ),
  DemoEntry(
    title: '空页面',
    icon: Icons.access_alarm_rounded,
    builder: (context) => const EmptyWidgetPage(),
  ),

];

typedef TapCallbackAction = void Function(BuildContext context);

class DemoEntry {
  /// 功能项的标题文本
  final String title;

  /// 功能项显示的图标
  final IconData icon;

  /// 点击功能项时的回调（可选）
  final TapCallbackAction? onTap;

  /// 构建功能项页面的函数（可选）
  final WidgetBuilder? builder;

  DemoEntry({
    required this.title,
    required this.icon,
    this.builder,
    this.onTap,
  });
}
