import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:jpat_tab_indicator/jpat_tab_indicator.dart';

import '../../../mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-08 11:23:48
/// FilePath: /mrd_flutter_framworks/lib/base/widgets/tab_bar/mrd_tab_bar.dart
/// Description:顶部tab页签
///

class MrdTabBar extends StatelessWidget {
  final MrdTabBarViewModel model;

  const MrdTabBar({required this.model, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return JpatBaseScopeWidget<MrdTabBarViewModel>(
      autoDispose: false,
      builder: (context, model, child) {
        return TabBar(
          tabs: model.tabs.map((e) => Tab(text: e.getContent())).toList(),
          indicatorWeight: 1.0,
          // labelPadding: EdgeInsets.only(left: 20.0.w, right: 0.0.w),
          //  indicatorPadding: EdgeInsets.only(left: 50.0.w, right: 0.0.w),
          controller: model.tabController,
          isScrollable: model.isScrollable,
          indicator: JpatMD2Indicator(
              //it begins here
              indicatorHeight: 3.w,
              indicatorColor: Colours.bgRed1,
              indicatorSize: model.indicatorSize //3 different modes tiny-normal-full
              ),
          unselectedLabelColor: Colours.bgBlack4,
          labelColor: Colours.bgRed1,
          labelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 14,
            //  fontWeight: FontWeight.w600,
          ),
          indicatorColor: Colours.bgRed1,
          indicatorSize: TabBarIndicatorSize.label,
          onTap: model.onChange,
        );
      },
      model: model,
    );
  }
}

///tabBar viewModel  更新item选中
class MrdTabBarViewModel extends JpatBaseStateModel {
  TabController tabController;
  bool isScrollable; //是否可滑动
  JpatMD2IndicatorSize indicatorSize; //宽度
  List<SCTabBarItemViewModel> tabs;
  int curIndex = 0;

  ///当前索引id
  ///索引变化监听
  final ValueChanged<int>? onChange;
  int lastTime = 0;

  @override
  init(params) {
    super.init(params);
    tabController.addListener(_handlerPageChange);
  }

  MrdTabBarViewModel(
      {required this.tabController,
      required this.tabs,
      this.onChange,
      this.isScrollable = false,
      this.indicatorSize = JpatMD2IndicatorSize.full});

  ///点击切换界面，更新tag的选择状态
  void changePage(int position) async {
    ///防止界面显示不正确，加入防误触
    var curTime = DateTime.now().millisecondsSinceEpoch;
    if (curTime - lastTime < 350) {
      return;
    }
    if (curIndex != position) lastTime = curTime;

    ///当前点击就是上一次点击不记录时间
    tabController.index = position;
  }

  @override
  void dispose() {
    tabController.removeListener(_handlerPageChange);
    super.dispose();
  }

  _handlerPageChange() {
    changeTab(tabController.index);
  }

  ///点击切换界面，更新tag的选择状态
  void changeTab(int position) {
    curIndex = position;
    if (onChange != null) onChange!(position);
    // fireEvent(ReceiveClearItemSelectEvent(null));
    for (var element in tabs) {
      if (tabs.indexOf(element) == position) {
        element.tagSelect = true;
      } else {
        element.tagSelect = false;
      }
    }
    notifyListeners();
  }

  ///点击切换界面，更新tag的选择状态
  void updateNum() {
    notifyListeners();
  }
}

///tabBar item 内容
class SCTabBarItemViewModel {
  ///标签文字部分内容
  String? tagContent;

  ///标签是否选择
  bool? tagSelect;

  ///标签显示的数量
  int? tagNum;

  String? id;

  ///界面显示的内容格式
  String getContent() {
    return "$tagContent";
  }
}
