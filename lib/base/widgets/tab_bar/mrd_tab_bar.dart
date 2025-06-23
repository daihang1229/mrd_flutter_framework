import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:jpat_tab_indicator/jpat_tab_indicator.dart';

import '../../../mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-08 11:23:48
/// FilePath: /mrd_flutter_framworks/lib/base/widgets/tab_bar/mrd_tab_bar.dart
/// Description: 自定义顶部Tab页签组件，提供统一的样式和交互行为
///

/// MrdTabBar - 京东物流移动研发部自定义Tab栏组件
///
/// 提供统一风格的顶部Tab页签，支持自定义指示器样式、滚动行为等
/// 基于Flutter原生TabBar进行封装，结合MVVM模式实现状态管理
///
/// 核心功能:
/// - 统一的Tab样式（字体、颜色、指示器）
/// - 支持可滚动和固定两种模式
/// - 自定义指示器宽度和样式
/// - 集成状态管理，支持点击切换和滑动切换
class MrdTabBar extends StatelessWidget {
  /// Tab栏视图模型，负责状态管理和业务逻辑
  final MrdTabBarViewModel model;

  /// 构造函数
  ///
  /// 参数:
  /// - model: MrdTabBarViewModel Tab栏视图模型
  /// - key: Key? 组件键
  const MrdTabBar({required this.model, super.key});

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
              indicatorSize:
                  model.indicatorSize //3 different modes tiny-normal-full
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

/// MrdTabBarViewModel - Tab栏视图模型
///
/// 负责Tab栏的状态管理和业务逻辑，包括Tab项的选中状态、切换事件处理等
/// 基于MVVM模式设计，与UI组件解耦
///
/// 核心功能:
/// - 管理Tab项数据和状态
/// - 处理Tab切换事件
/// - 提供Tab状态更新方法
class MrdTabBarViewModel extends JpatBaseStateModel {
  /// Tab控制器，用于控制Tab的切换和动画
  TabController tabController;

  /// 是否可滚动，当Tab项较多时设置为true
  bool isScrollable;

  /// 指示器宽度样式
  JpatMD2IndicatorSize indicatorSize;

  /// Tab项列表
  List<SCTabBarItemViewModel> tabs;

  /// 当前选中的Tab索引
  int curIndex = 0;

  /// Tab切换回调函数
  final ValueChanged<int>? onChange;

  /// 上次点击时间戳，用于防止快速点击
  int lastTime = 0;

  /// 初始化方法
  ///
  /// 在模型初始化时添加Tab控制器监听
  @override
  init(params) {
    super.init(params);
    tabController.addListener(_handlerPageChange);
  }

  /// 构造函数
  ///
  /// 参数:
  /// - tabController: TabController Tab控制器
  /// - tabs: List<SCTabBarItemViewModel> Tab项列表
  /// - onChange: ValueChanged<int>? Tab切换回调
  /// - isScrollable: bool 是否可滚动，默认为false
  /// - indicatorSize: JpatMD2IndicatorSize 指示器宽度样式，默认为full
  MrdTabBarViewModel(
      {required this.tabController,
      required this.tabs,
      this.onChange,
      this.isScrollable = false,
      this.indicatorSize = JpatMD2IndicatorSize.full});

  /// 切换页面
  ///
  /// 通过索引切换到指定Tab页面，包含防误触逻辑
  ///
  /// 参数:
  /// - position: int 目标Tab索引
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

  /// 释放资源
  ///
  /// 在模型销毁时移除Tab控制器监听
  @override
  void dispose() {
    tabController.removeListener(_handlerPageChange);
    super.dispose();
  }

  /// Tab控制器变化处理
  ///
  /// 当Tab控制器索引变化时更新选中状态
  void _handlerPageChange() {
    changeTab(tabController.index);
  }

  /// 更新Tab选中状态
  ///
  /// 根据索引更新Tab项的选中状态，并触发回调
  ///
  /// 参数:
  /// - position: int 选中的Tab索引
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

  /// 更新Tab数量
  ///
  /// 当Tab项数量变化时刷新UI
  void updateNum() {
    notifyListeners();
  }
}

/// SCTabBarItemViewModel - Tab项视图模型
///
/// 表示单个Tab项的数据模型，包含文本内容、选中状态等信息
///
/// 核心属性:
/// - tagContent: Tab显示的文本内容
/// - tagSelect: Tab是否被选中
/// - tagNum: Tab显示的数量标记（如未读消息数）
/// - id: Tab的唯一标识
class SCTabBarItemViewModel {
  /// Tab显示的文本内容
  String? tagContent;

  /// Tab是否被选中
  bool? tagSelect;

  /// Tab显示的数量标记（如未读消息数）
  int? tagNum;

  /// Tab的唯一标识
  String? id;

  /// 获取Tab显示内容
  ///
  /// 返回格式化后的Tab显示文本
  ///
  /// 返回值:
  /// - String Tab显示的文本内容
  String getContent() {
    return "$tagContent";
  }
}
