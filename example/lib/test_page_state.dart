///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 16:31:18
/// FilePath: /jpat_flutter_state_manage/example/lib/test_page_state.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:jpat_flutter_state_manage/src/uitls/jpat_navigator_util.dart';

class TestPage extends JpatBasePage {
  TestPage({queryParams}) : super(params: queryParams);
  @override
  State<StatefulWidget> createState() => _TestPageState();
}

class _TestPageState extends JpatBasePageState<TestPage, TestPageVM> {
  @override
  Widget createBodyWidget(Widget noUpdateWidget) {
    return Column(
      children: [
        InkWell(
            onTap: () {
              print('结尾');
              // JpatNavigatorUtil.pop(context,obj:true);
              model.testTranslucenceLoading();
            },
            child: Container(
              width: 100,
              height: 100,
              color: Colors.yellow,
              child: Text('测试内容'),
            )),
      ],
    );
  }

  @override
  TestPageVM initModel() {
    return TestPageVM();
  }

  @override
  String getTitle() {
    return '你好';
  }
}

class TestPageVM extends JpatBaseStateModel {
  @override
  void initLoadData() async {
    super.initLoadData();
    setLoading();
    await Future.delayed(Duration(seconds: 1));
    setSuccess();
  }

  void testTranslucenceLoading() async {
    print('打印');
    setTransLoading();
    await Future.delayed(Duration(seconds: 3));
    setSuccess();
  }
}
