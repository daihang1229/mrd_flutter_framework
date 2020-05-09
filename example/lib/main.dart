///
/// Author: liyanjun43@jd.com
/// Date: 2020-04-24 17:11:43
/// LastEditTime: 2020-05-09 16:29:58
/// FilePath: /mrd_flutter_framworks/example/lib/main.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' as FLUTTER_SCREENUTIL;

void main() => runApp(MyApp());
class MyApp extends StatelessWidget {
   JDBaseFrame jdBaseFrame;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      supportedLocales: [
        const Locale('zh', 'CN'),
        const Locale('en', 'US'),
      ],
      home: MyHomePage(),
      theme: ThemeData(
        primaryColor: Colors.red[100],
        accentColor: Colors.redAccent[100],
      ),
      // navigatorObservers: [routeObserver],
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key key}) : super(key: key);
  static final String name = "/";

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  StreamSubscription streamSubscription;

  String _platformVersion = 'Unknown';
  JDBaseFrame jdBaseFrame;
  @override
  void initState() {
    super.initState();
    initPlatformState();
    jdBaseFrame = new JDBaseFrame(this,() {

    });
    jdBaseFrame.showLoadingTranslucenceWidget();
    jdBaseFrame.showContentWidget();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
//      platformVersion = await MrdFlutterFramworks.platformVersion;
    print('====qiao===${CommonChannel.pin}===');

    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    if (streamSubscription != null) {
      streamSubscription.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    ///初始化字体颜色适配 按照设计稿 375配置
    FLUTTER_SCREENUTIL.ScreenUtil.init(context, width: 375);

    return  Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
//        body: Center(
//          child: new ProgressView(),
//        ),
        body: jdBaseFrame.buidStateWidget(
          new Container(
            child: InkWell(
              onTap: () => test(),
              child: Text('点击测试'),
            ),
          )
        ),
    );
  }

  test(){
    print('12312');
    JDDialogCommonUtils.showCommontDialog(context, 'test');
  }
}
