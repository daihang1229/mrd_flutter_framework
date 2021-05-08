import 'dart:async';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 18:01:36
/// FilePath: /mrd_flutter_framworks/example/lib/test_list_page.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base.dart';




class TestListPage extends BasePage{
  TestListPage({queryParams}) : super(params: queryParams);

  @override
   State<StatefulWidget> createState() => _TestListPageState();
}

class _TestListPageState extends BasePageState<TestListPage,TestListPageVM> {

  @override
    Widget createBodyWidget(Widget noUpdateWidget) {
       return ComSmartFutureListWithConsumer<TestListPageVM>(
        model: model,
        showBtnRefresh: true,
        itemBuilder: (context, index) {
          return Container(
            height: 100,
            color: Colors.yellow,
            child: Text("$index---${model.mList[index].groupNum}"),);
          // return SCHomeForwardItemWidget(
          //   model: model.mList[index],
          // );
        });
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
  Future<List<ListModel>> loadData({int pageNum})async {
      //  await Future.delayed(Duration(seconds: 1));
    // return time ==0? mockData(15):mockData(5);

    Completer<List<ListModel>> completer = Completer<List<ListModel>>();
    Future<List<ListModel>> future = completer.future;
      Future.delayed(Duration(seconds: 1),(){
        List<ListModel> list = time ==0? mockData(15):mockData(5);
        completer.complete(list);
      });
   
   return future;
  }

 

  List<ListModel> mockData(int length )  {
    List<ListModel> dataList = [];
    for (int i = 0; i < length; i++) {
      ListModel itemViewModel = ListModel();
      dataList.add(itemViewModel);
    }
    time ==0?time = 1:time =0;
  
    return dataList;
  }
  
}


//城配正向
class ListModel{


  get groupNum{
    return "20";
  }

  
}