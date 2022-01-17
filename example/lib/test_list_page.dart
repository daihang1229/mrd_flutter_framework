import 'dart:async';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 18:01:36
/// FilePath: /mrd_flutter_framworks/example/lib/test_list_page.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:jpat_flutter_state_manage/src/uitls/jpat_navigator_util.dart';
import 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';
import 'test_page_state.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/driverapp_interceptors.dart';

class TestListPage extends MrdBasePage {
  TestListPage({queryParams}) : super(params: queryParams);

  @override
  State<StatefulWidget> createState() => _TestListPageState();
}

class _TestListPageState extends MrdBasePageState<TestListPage, TestListPageVM> {
  @override
  Widget createBodyWidget(Widget? noUpdateWidget) {
    return JpatComSmartFutureListWithConsumer<TestListPageVM>(
        model: model,
        showBtnRefresh: true,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              model.clickPageWithIndex(index); //点击记录某一行
              JpatNavigatorUtil.pushPage(context, TestPage())!.then((value) {
                if (value == true) model.onreloadReplacePage(); //刷新某一页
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
  // TODO: implement textScaleFactor
  double get textScaleFactor => 1.0;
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
          DriverAppLogInterceptor t = DriverAppLogInterceptor();
          // t.test('哈哈');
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

class TestListPageVM extends JpatBaseStateFutureRefreshListModel<ListModel> {
  int time = 0;
  @override
  Future<List<ListModel>> loadData({int? pageNum}) async {
    print('pageNum===$pageNum');
    Completer<List<ListModel>> completer = Completer<List<ListModel>>();
    Future<List<ListModel>> future = completer.future;
    //正常
    if (pageNum == 1) {
      Future.delayed(Duration(seconds: 1), () {
        List<ListModel> list = time == 0 ? mockData(15) : mockData(5);
        completer.complete(list);
      });
    } else {
      //  异常
      Future.delayed(Duration(seconds: 1), () {
        completer.completeError(JpatFetchDataError(message: '失败', type: JpatFetchDataErrorType.fetchFailed));
      });
    }

    return future;
  }

  @override
  void showToast(JpatFetchDataError error) {
    BotToast.showText(text: error.type == JpatFetchDataErrorType.noData ? '暂无数据' : error.message ?? '');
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
