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
        itemBuilder: (context, index) {
          return Container(child: Text("$index---${model.mList[index].groupNum}"),);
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
     await Future.delayed(Duration(seconds: 1));
    return time ==0? mockData(15):mockData(5);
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

  get lineName{
    return "通州一号线路";
  }

  get shopName{
    return "七鲜7fresh经海路亦庄店";
  }

  get shopAddress{
    return "北京市通州区马驹桥镇合生世界分拣中心";
  }

  get shopTakeTime{
    return "2021.05.03 16:00";
  }


  get groupNum{
    return "20";
  }

  get groupCenterNum{
    return "6";
  }
}