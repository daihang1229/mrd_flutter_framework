import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/safe_state.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:sp_util/sp_util.dart';

GlobalKey<NavigatorState> coKey = GlobalKey();

Future<void> main() async {
  await _initAsync();
  runApp(MyApp());
}

Future _initAsync() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SpUtil.getInstance();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return JDLUIKit(
      navigatorKey: coKey,
      ///导航器key，此属性必填
      theme: AppThemes.getM2ThemeData(),
      child: MaterialApp(
        navigatorKey: coKey,
        title: 'Flutter Example',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: MyHomePage(title: '测试'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends SafeState<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    safeSetState(() {
      _counter++;
    });
  }

  void _openDnsPage() {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
      return const HttpDnsSettingPage();
    }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              '你已经点击按钮次数:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openDnsPage,
        tooltip: 'httpDns设置',
        child: const Icon(Icons.add),
      ),
    );
  }
}
