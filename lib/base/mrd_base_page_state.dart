import 'package:flutter/material.dart';
import 'package:jpat_flutter_appbar/jpat_flutter_appbar.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:provider/provider.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:50:47
/// FilePath: /mrd_flutter_framworks/lib/base/mrd_base_page_state.dart
/// Description: 基础页面状态管理类，集成JpatBasePageState，实现页面埋点和统一UI风格
///

/// MrdBasePage - 京东物流移动研发部基础页面组件
///
/// 继承自JpatBasePage，为应用提供统一的页面基类
/// 所有页面组件应继承此类，以确保统一的页面行为和风格
///
/// 使用示例:
/// ```dart
/// class MyPage extends MrdBasePage {
///   const MyPage({Key? key}) : super(key: key);
///
///   @override
///   State<StatefulWidget> createState() => _MyPageState();
/// }
/// ```
abstract class MrdBasePage extends JpatBasePage {
  const MrdBasePage({super.key, super.params});
}

/// MrdBasePageState - 京东物流移动研发部基础页面状态类
///
/// 继承自JpatBasePageState，为应用提供统一的页面状态管理
/// 实现了页面埋点、统一AppBar样式、加载状态UI等基础功能
///
/// 泛型参数:
/// - W: 页面Widget类型，必须是JpatBasePage的子类
/// - T: 状态模型类型，必须是JpatBaseStateModel的子类
///
/// 核心功能:
/// - 自动页面埋点（进入和退出）
/// - 统一的AppBar样式
/// - 统一的加载状态UI
/// - 文本缩放因子管理
abstract class MrdBasePageState<W extends JpatBasePage, T extends JpatBaseStateModel> extends JpatBasePageState<W, T> {
  /// 初始化状态
  ///
  /// 在页面创建时自动调用，完成以下操作:
  /// - 调用父类初始化
  /// - 记录页面导航状态
  /// - 发送页面开始埋点事件
  @override
  void initState() {
    super.initState();
    NavigatorUtil.navigatorMap[widget.toString()] = true;
    CommonChannel.trackBeginPage(runtimeType.toString());

    CommonChannel.createPage(getPageName());
  }

  String getPageName() {
    return runtimeType.toString();
  }

  /// 释放资源
  ///
  /// 在页面销毁时自动调用，完成以下操作:
  /// - 更新页面导航状态
  /// - 发送页面结束埋点事件
  /// - 调用父类资源释放
  @override
  void dispose() {
    NavigatorUtil.navigatorMap[widget.toString()] = false;
    CommonChannel.trackEndPage(runtimeType.toString());
    CommonChannel.destroyPage(getPageName());
    super.dispose();
  }

  /// 创建应用栏
  ///
  /// 提供统一的AppBar样式，包括:
  /// - 居中标题
  /// - 标准字体大小和颜色
  /// - 白色背景
  /// - 返回按钮行为
  ///
  /// 返回值:
  /// - Widget AppBar组件
  @override
  Widget createAppBar() {
    return JpatAppbarWidgets.jpatcreateCommonTitleCenterAppBar(
      getTitle(),
      fontSize: FontSize.font_ssp18,
      color: Colours.textBlack2,
      bgColor: Colors.white,
      hasBackStr: false,
      onBack: () {
        NavigatorUtil.pop(context);
        // JpatNavigatorUtil.pop(context);
      },
    );
  }

  /// 创建加载状态组件
  ///
  /// 提供统一的加载中UI样式，在页面加载数据时显示
  ///
  /// 返回值:
  /// - Widget 加载状态组件
  @override
  Widget createLoadingWidget() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(bottom: 50),
            color: Colors.transparent,
            child: mrdDarkLoading,
          ),
        ),
      ],
    );
  }

  /// 获取文本缩放因子
  ///
  /// 通过Provider获取全局文本缩放设置，用于控制页面文本大小
  ///
  /// 返回值:
  /// - double 文本缩放因子
  @override
  double get textScaleFactor => Provider.of<TextScaleProvider>(context).textScale;
}
