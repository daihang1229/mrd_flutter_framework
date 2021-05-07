///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 16:31:18
/// FilePath: /mrd_flutter_framworks/example/lib/test_page_state.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base.dart';


class TestPage extends BasePage{
  TestPage({queryParams}) : super(params: queryParams);

  @override
   State<StatefulWidget> createState() => _TestPageState();
}

class _TestPageState extends BasePageState<TestPage,TestPageVM> {

  @override
    Widget createBodyWidget(Widget noUpdateWidget) {
         return Container(
           width: 100,
           height: 100,
           color: Colors.yellow,
         );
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
    setNetError();
  }
}

