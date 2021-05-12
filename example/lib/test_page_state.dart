///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 16:31:18
/// FilePath: /mrd_flutter_framworks/example/lib/test_page_state.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
class TestPage extends BasePage {
  TestPage({queryParams}) : super(params: queryParams);
  @override
  State<StatefulWidget> createState() => _TestPageState();
}

class _TestPageState extends BasePageState<TestPage, TestPageVM> {
  @override
  Widget createBodyWidget(Widget noUpdateWidget) {
    return Column(
      children: [
        InkWell(
            onTap: () {
              //  TimesTools.test('测试有栈点击3000次', () {
                // for (var i = 0; i < 3000; i++) {
                 
                  logD('测试有栈点击');
                  testlog();
                  print('结尾');
                  NavigatorUtil.pop(context,obj:true);
                // }
              // });
            },
            child: Container(
              width: 100,
              height: 100,
              color: Colors.yellow,
              child: Text('有堆栈'),
            )),
        // Container(height: 20),
        // InkWell(
        //     onTap: () {
        //       TimesTools.test('测试栈点击3000次', () {
        //         for (var i = 0; i < 3000; i++) {
        //           logI1('测试没堆栈点击');
        //         }
        //       });
        //     },
        //     child: Container(
        //       width: 100,
        //       height: 100,
        //       color: Colors.yellow,
        //       child: Text('无堆栈'),
        //     )),
      ],
    );
  }

  testlog(){
    logD('测试哈哈哈',needcallInfo: true);
  }

  @override
  TestPageVM initModel() {
    // TODO: implement initModel
    return TestPageVM();
  }

  @override
  String getTitle() {
    // TODO: implement getTitle
    return '你好';
  }
}

class TestPageVM extends BaseStateModel {
  @override
  void initLoadData() async {
    super.initLoadData();
    setLoading();
    await Future.delayed(Duration(seconds: 1));
    // setError('1231');
    // setEmpty();
    // setNetError();
    setSuccess();
  }
}
