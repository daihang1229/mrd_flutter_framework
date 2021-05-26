import 'dart:async';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 18:01:36
/// FilePath: /mrd_flutter_framworks/example/lib/test_list_page.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks_example/test_page_state.dart';
class TestListPage extends BasePage {
  TestListPage({queryParams}) : super(params: queryParams);

  @override
  State<StatefulWidget> createState() => _TestListPageState();
}

class _TestListPageState extends BasePageState<TestListPage, TestListPageVM> {
  
  @override
  Widget createBodyWidget( Widget noUpdateWidget) {
    return ComSmartFutureListWithConsumer<TestListPageVM>(
        model: model,
        showBtnRefresh: true,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: (){
              model.clickPageWithIndex(index);//点击记录某一行
              NavigatorUtil.pushPage(context, TestPage()).then((value){
                if(value == true) model.onreloadReplacePage();//刷新某一页
              });
            },
            child: Container(
            height: 100,
            color: Colors.yellow,
            child: Text("$index---${model.mList[index].groupNum}"),
          ),
          );
          // return SCHomeForwardItemWidget(
          //   model: model.mList[index],
          // );
        });
  }

  @override
  // TODO: implement showBottomBar
  bool get showBottomBar => true;
  @override
  Widget createBottomBar() {
    return Container(
      width: MediaQuery.of(context).size.width,
      color: Colors.white,
      height: 60.0,
      alignment: Alignment.center,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          debugPrint('点击');
        showLoadingDialog(text: '加载中...' );
         await Future.delayed(Duration(seconds: 1));
         showLoadingDialog(text: '登录中...' );
        await Future.delayed(Duration(seconds: 3));
        dismissLoadingDialog();
        },
        child: Container(
          width: 250.0,
          height: 40.0,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: const LinearGradient(colors: [Color(0xFFE34D44), Color(0xFFFF643F)]),
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
          child: Text(
            '提交',
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  TestListPageVM initModel() {
    // TODO: implement initModel
    return TestListPageVM();
  }

  @override
  String getTitle() {
    return '分页的demo';
  }
}

class TestListPageVM extends BaseStateFutureRefreshListModel<ListModel> {
  int time = 0;
  @override
  Future<dynamic> loadData({int pageNum}) async {
    print('pageNum===$pageNum');
    Completer<List<ListModel>> completer = Completer<List<ListModel>>();
    Future<List<ListModel>> future = completer.future;
    Future.delayed(Duration(seconds: 1), () {
      List<ListModel> list = time == 0 ? mockData(15) : mockData(5);
      completer.complete(list);
    });

    return future;
  }

  

  List<ListModel> mockData(int length) {
    List<ListModel> dataList = [];
    for (int i = 0; i < length; i++) {
      ListModel itemViewModel = ListModel();
      dataList.add(itemViewModel);
    }
    time == 0 ? time = 1 : time = 0;

    return dataList;
  }
}

class ListModel {
  get groupNum {
    return "20";
  }
}
