///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 16:31:18
/// FilePath: /mrd_flutter_framworks/example/lib/test_page_state.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';
class TestPage extends  JpatBasePage {
  TestPage({queryParams}) : super(params: queryParams);
  @override
  State<StatefulWidget> createState() => _TestPageState();
}
class _TestPageState extends  MrdBasePageState<TestPage, TestPageVM> {
  @override
  Widget createBodyWidget(Widget noUpdateWidget) {
    return Column(
      children: [
        InkWell(
            onTap: () {    
            logD('测试有栈点击');
                  testlog();
                  print('结尾');
                  // JpatNavigatorUtil.pop(context,obj:true);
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
  testlog(){
    logD('测试哈哈哈',needCallInfo: true);
    logD('测试哈哈哈11',needCallInfo: true,isCallSuper: true);
  }

  @override
  String getTitle() {
    return '你好';
  }
}

class TestPageVM extends  JpatBaseStateModel {
  @override
  void initLoadData() async {
    super.initLoadData();
    setLoading();
    await Future.delayed(Duration(seconds: 1));
    setSuccess();
  }
}
