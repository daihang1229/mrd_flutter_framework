import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' as flutter_screenutil;
import 'package:get/get.dart';
import 'package:jd_flutter_lifecycle_state/flutter_lifecycle_state.dart';
import 'package:provider/provider.dart';
import 'package:mrd_flutter_framworks/base/config.dart'; // 自定义基础配置
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import 'package:oktoast/oktoast.dart';
import 'package:base_network/constants/env_constants.dart';
import 'package:base_network/network_base_info.dart';
import 'package:sp_util/sp_util.dart';
import 'package:mrd_flutter_framworks/verdors/engine/route/flutter_route_recorder_engine.dart';

import 'config.dart';

///
/// Demo 页面入口 在 config.dart 中 demoEntries 顺序增加入口
///
Future<void> main() async {
  await _initAsync();
  runApp(const MyApp());
}

Future _initAsync() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SpUtil.getInstance();
  await CommonChannel.initCommonParams();
  CommonChannel.appId = EnvConstants.jdHelpAppId;
  BaseConfigArgs.APP_ID = CommonChannel.appId!;
  NetWorkBaseInfo()
    ..setPin(CommonChannel.pin)
    ..setTruthPin(CommonChannel.truthPin)
    ..setA2(CommonChannel.a2)
    ..setDevelopModeType(CommonChannel.developModeType)
    ..setDefaultLopDn(EnvConstants.jdHelpLopOn)
    ..setAppId(EnvConstants.jdHelpAppId)
    ..setClientVersion(CommonChannel.clientVersion);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [ChangeNotifierProvider.value(value: TextScaleProvider())],
      child: OKToast(
        child: JDLUIKit(
          navigatorKey: comNavigatorKey,
          theme: AppThemes.getM2ThemeData(),
          child: GetMaterialApp(
            navigatorKey: comNavigatorKey,
            builder: BotToastInit(), // 初始化BotToast
            navigatorObservers: [routeObserver, BotToastNavigatorObserver()],
            home: DemoGridPage(),
          ),
        ),
      ),
    );
  }
}

/// 通用可配置 DEMO 网格页
class DemoGridPage extends StatelessWidget {
  const DemoGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 按照设计稿 375 配置
    flutter_screenutil.ScreenUtil.init(context, designSize: const Size.fromWidth(375));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo 功能入口'),
        centerTitle: true,
        // 添加返回按钮
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // 返回上一页，如果没有上一页则退出应用
            if (Navigator.canPop(context)) {
              Navigator.of(context).pop();
            } else {
              // 在实际应用中，可能需要显示退出确认对话框
              // 这里简单实现直接退出
              CommonChannel.onBackPress();
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.query_stats),
            onPressed: () {
              FlutterRouteRecorderEngine.instance.printHistory();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: demoEntries.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 一行 3 个
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final entry = demoEntries[index];
            return GestureDetector(
              onTap: () {
                if (entry.onTap != null) {
                  entry.onTap!(context);
                  return;
                }
                Navigator.of(context).push(
                  MaterialPageRoute(builder: entry.builder!),
                );
              },
              child: Card(
                elevation: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(entry.icon, size: 40, color: Theme.of(context).primaryColor),
                    const SizedBox(height: 12),
                    Text(
                      entry.title,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
