///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-07 18:43:42
/// FilePath: /mrd_flutter_framworks/example/lib/test_list1_page.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks_example/test_page_state.dart';
class TestList1Page extends BasePage {
  TestList1Page({queryParams}) : super(params: queryParams);

  @override
  State<StatefulWidget> createState() => _TestList1PageState();
}

class _TestList1PageState extends BasePageState<TestList1Page, TestList1PageVM> {
  @override
  Widget createBodyWidget(Widget noUpdateWidget) {
    return ComSmartListWithConsumer<TestList1PageVM>(
        model: model,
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
  String getTitle() {
    // TODO: implement getTitle
    return '分页demo';
  }

  @override
  TestList1PageVM initModel() {
    // TODO: implement initModel
    return TestList1PageVM();
  }
}

class TestList1PageVM extends ViewStateRefreshListModel<ListModel> {
  int time = 0;

  mockData(int length) {
    //  updatePage('data',error:true,errorMessage: 'aaa');
    //  return;
    List<ListModel> dataList = [];
    for (int i = 0; i < length; i++) {
      ListModel itemViewModel = ListModel();
      dataList.add(itemViewModel);
    }
    time == 0 ? time = 1 : time = 0;

    updatePage(dataList);
  }


  @override
  loadData({int pageNum})async  {
    print('page:$pageNum');
      return  Future.delayed(Duration(seconds: 1),(){
          mockData(15);
      });
  }
  
  
}

class ListModel {
  get groupNum {
    return "20";
  }
}
