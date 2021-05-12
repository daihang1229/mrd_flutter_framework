///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:10:52
/// FilePath: /mrd_flutter_framworks/lib/base/page/base_page_state.dart
/// Description:
///
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/style/images.dart';
import 'package:mrd_flutter_framworks/base/widget/base_empty_widget.dart';
import 'package:mrd_flutter_framworks/base/widget/keyboard_destoryer.dart';
import 'package:provider/provider.dart';
import 'package:jd_flutter_lifecycle_state/flutter_lifecycle_state.dart';
import '../page_state.dart';
import '../uitls/log_utils.dart';
import '../base_state_model.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
/*
 * 界面骨架
 * 统一处理界面级别的widget
 */

abstract class BasePage extends StatefulWidget {
  // final String tagInStateWithLifecycle = 'StateWithLifecycle';
  final Map params; //界面传递参数
  BasePage({Key key, this.params}) : super(key: key);
}

/*
 * 状态基类
 * 封装appbar、body(loadingPage\emptyPage\errorPage)、bottomBar
 * body支持界面状态管理(BaseStateModel)。idle -> loading -> success\error\empty;
 */
abstract class BasePageState<W extends BasePage, T extends BaseStateModel> extends StateWithLifecycle<W> with AutomaticKeepAliveClientMixin {
  final String tagInStateWithLifecycle = 'StateWithLifecycle';

  ///界面viewModel
  T model; //界面viewModel
  ///是否是第一次初始化
  bool _firstInit = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    model = initModel();
    model.context = context;
    String runtimeType = widget.runtimeType.toString();
    logD("进入 $runtimeType", needcallInfo: false);
    CommonChannel.trackBeginPage(this.runtimeType.toString());
    super.initState();
  }

  ///initState获取字符串或者依赖资源会出错，在这里进行初始化操作
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_firstInit) {
      // model.attachFirstFrame = false;
      model.init(widget.params);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        model.attachFirstFrame = true;
        firstFrameCallback();
      });
      model.initLoadData();
      _firstInit = false;
    }
  }

  @override
  void dispose() {
    String runtimeType = widget.runtimeType.toString();
    logD('退出 $runtimeType ', needcallInfo: false);
    CommonChannel.trackEndPage(this.runtimeType.toString());
    if (autoDisposeModel) model?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ScreenUtil.getInstance().init(context);
    super.build(context);
    assert(() {
      logD("${widget.runtimeType.toString()}  BasePageState  调用了build",needcallInfo: false);
      return true;
    }());
    return dealAndroidBack ? WillPopScope(child: _buildContentWidget(), onWillPop: dealAndroidBackAction) : _buildContentWidget();
  }

  Widget _buildContentWidget() {
    // MediaQuery(
    //   data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
    //   child:);
    return ChangeNotifierProvider<T>.value(
      value: model,
      child: Builder(builder: (ctx) {
        model.context = ctx;
        return Scaffold(
          appBar: showAppBar ? createAppBar() : null,
          resizeToAvoidBottomInset: false,
          backgroundColor: Colours.bg_white,
          body: Container(
            color: Colours.bg_fff6f6f6,
            child: Selector<T, PageState>(
              selector: (context, model) {
                return model.pageState;
              },
              child: createNotUpdateChild(context) ?? Container(),
              builder: (context, state, parent) {
                assert(() {
                  logD("${widget.runtimeType.toString()} BasePageState  Selector -> builder  ${model.pageState}",needcallInfo: false);;
                  return true;
                }());
                if (model.isSuccess)
                  return autoDissmisskeyBoard
                      ? KeyboardDestroyer(
                          child: createBodyWidget(createNotUpdateChild(context)),
                        )
                      : createBodyWidget(createNotUpdateChild(context));
                if (model.isEmpty) return createEmptyWidget();
                if (model.isError) return createErrorWidget();
                if (model.isLoading) return createLoadingWidget();
                if (model.isErrorUnNetWork) return createErrorNoNetWidget();
                return Container();
              },
            ),
          ),
          bottomNavigationBar: SafeArea(child: showBottomBar ? createBottomBar() : SizedBox.shrink()) ,
        );
      }),
    );
  }

  @protected
  Widget createAppBar() {
    return createCommonTitleCenterAppBar(getTitle(), 
    onBack: (){
      NavigatorUtil.pop(context);
    },
    bgImagePackage: 'mrd_flutter_framworks');
  }

  double getBottomPadding() {
    return MediaQuery.of(context).padding.bottom;
  }

  @protected
  Widget createBottomBar() {
    return Container();
  }

  @protected
  Widget createLoadingWidget() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Expanded(child: EmptyInnerProgressWidget()),
      ],
    );
  }

  @protected
  Widget createEmptyWidget() {
    return BaseErrorContentWidget(
      model.initLoadData,
      message: StringUtils.checkStringEmpty(model.errorMessage).isEmpty ? '暂无数据' : model.errorMessage,
      operateName: '点击刷新',
      onOperateTap: model.initLoadData,
      icon: JDConstants.frame_no_data_image_path,
      needErrorImage: needErrorImage,
    );
  }

  @protected
  Widget createErrorWidget() {
    return BaseErrorContentWidget(
      model.initLoadData,
      message: model.errorMessage,
      operateName: '点击刷新',
      onOperateTap: model.initLoadData,
      icon: JDConstants.frame_wrong_data_image_path,
      needErrorImage: needErrorImage,
    );
  }

  @protected
  Widget createErrorNoNetWidget() {
    return Builder(builder: (context) {
      return BaseErrorContentWidget(
        model.initLoadData,
        message: model.errorMessage,
        operateName: '点击刷新',
        icon: JDConstants.frame_net_error_image_path,
        onOperateTap: model.initLoadData,
        needErrorImage: needErrorImage,
      );
    });
  }

  @protected
  Widget createNotUpdateChild(BuildContext context) => null;

  /// 用于让子类去实现的初始化方法
  @protected
  void onCreate() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onCreate()');
      return true;
    }());
    model.onCreate();
  }

  /// 用于让子类去实现的不可见变为可见时的方法
  @protected
  void onResume() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onResume()');
      return true;
    }());
    model.onResume();
  }

  /// 用于让子类去实现的可见变为不可见时调用的方法。
  @protected
  void onPause() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onPause()');
      return true;
    }());
    model.onPause();
  }

  /// 用于让子类去实现的销毁方法。
  @protected
  void onDestroy() {
    assert(() {
      logD('${this.runtimeType.toString()} --> onDestroy()',needcallInfo: false);;
      return true;
    }());
    model.onDestroy();
  }

  ///界面初始化后回调：可以获取初始化时候界面的状态（布局大小等等）
  @protected
  void firstFrameCallback() {
    assert(() {
      logD("${runtimeType.toString()} -> firstFrameCallback",needcallInfo: false);
      return true;
    }());
  }

  ///处理安卓回调 让子类去实现
  @protected
  void dealAndroidBackAction() {
    assert(() {
      logD("${runtimeType.toString()} -> dealAndroidBackAction",needcallInfo: false);
      return true;
    }());
  }

  /*
   * 界面标题栏
   */
  @protected
  bool get showAppBar => true;

  /*
   * 是否处理安卓返回键
   */
  @protected
  bool get dealAndroidBack => false;

  /*
   * 失败页面是否需要上部图片
   */
  @protected
  bool get needErrorImage => true;

  /*
   * 是否自动隐藏键盘，默认false
   */
  @protected
  bool get autoDissmisskeyBoard => false;

  /*
   * 界面底部栏
   */
  @protected
  bool get showBottomBar => false;

  /*
   * 自动释放model
   */
  @protected
  bool get autoDisposeModel => true;

  /*
   *  界面标题
   */
  @protected
  String getTitle() => "";

  /*
   *  初始化model
   */
  T initModel();

  /*
   * @param noUpdateWidget不刷新widget
   */
  @protected
  Widget createBodyWidget(Widget noUpdateWidget);
}
