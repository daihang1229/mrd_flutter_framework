///
/// Author: liyanjun43@jd.com
/// Date: 2020-04-24 17:11:43
/// FilePath: /mrd_flutter_framworks/example/lib/main.dart
/// Description:
///
import 'dart:async';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' as FLUTTER_SCREENUTIL;
import 'package:jd_flutter_lifecycle_state/flutter_lifecycle_state.dart' as LIFECYCLE;
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks_example/test_list1_page.dart';
import 'package:mrd_flutter_framworks_example/test_list_page.dart';
import 'package:mrd_flutter_framworks_example/test_notice_page.dart';
import 'package:mrd_flutter_framworks_example/test_page_state.dart';
import 'package:mrd_flutter_framworks_example/test_toast_page.dart';
import 'test_button_page.dart';
import 'package:provider/provider.dart';
import 'package:jpat_flutter_log_pkg/jpat_flutter_log_pkg.dart';

Future<void> main() async {
  await _initAsync();
  return runApp(MyApp());
}

Future _initAsync() async {
  Logger.init(online: false);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [ChangeNotifierProvider.value(value: TextScaleProvider())],
        child: FLUTTER_SCREENUTIL.ScreenUtilInit(
          designSize: Size(375, 812), //按照
          builder: () => MaterialApp(
            localizationsDelegates: [
              GlobalCupertinoLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate
            ],
            navigatorKey: comNavigatorKey,
            //调用BotToastInit
            builder: BotToastInit(),
            //注册路由观察者
            supportedLocales: [
              const Locale('zh', 'CN'),
              const Locale('en', 'US'),
            ],
            locale: const Locale('zh', 'CN'),
            navigatorObservers: [LIFECYCLE.routeObserver, BotToastNavigatorObserver()],
            home: MyHomePage(),
            theme: ThemeData(
              primaryColor: Colors.red[100],
              accentColor: Colors.redAccent[100],
            ),
            // navigatorObservers: [routeObserver],
          ),
        ));
  }
}

class InitApp extends StatefulWidget {
  @override
  _InitAppState createState() => _InitAppState();
}

class _InitAppState extends State<InitApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key}) : super(key: key);
  static final String name = "/";

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  StreamSubscription? streamSubscription;

  // String _platformVersion = 'Unknown';
  late JDBaseFrame jdBaseFrame;

  @override
  void initState() {
    super.initState();
    initPlatformState();
    jdBaseFrame = new JDBaseFrame(this, () {});
    jdBaseFrame.showLoadingTranslucenceWidget();
    // jdBaseFrame.showContentWidget();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    // String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
//      platformVersion = await MrdFlutterFramworks.platformVersion;
      print('====qiao===${CommonChannel.pin}===');
    } on PlatformException {
      // platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    // setState(() {
    //   _platformVersion = platformVersion;
    // });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    if (streamSubscription != null) {
      streamSubscription!.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    ///初始化字体颜色适配 按照设计稿 375配置
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plugin example app'),
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          InkWell(
            child: Text('测试单个mvvm', textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestPage());
            },
          ),
          Container(height: 10),
          InkWell(
            child: Text('分页的mvvm 1倍', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestListPage());
            },
          ),
          Container(height: 10),
          InkWell(
            child: Text('可以控制失败和成功按钮的mvvm 2倍', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestList1Page());
            },
          ),
          Container(height: 10),
          InkWell(
            child: Text('可以控制失败和成功按钮的mvvm 3倍', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestList1Page());
            },
          ),
          InkWell(
            child: Text('京驿按钮', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestButtonPage());
            },
          ),
          InkWell(
            child: Text('京驿轻提示', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestToastPage());
            },
          ),
          InkWell(
            child: Text('京驿notice提示', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colours.textRed1)),
            onTap: () {
              NavigatorUtil.pushPage(context, TestNoticePage());
            },
          ),
        ]),
      ),
    );
  }

  test() {
    JDDialogCommonUtils.showCommontDialog(context, 'test');
  }
}
