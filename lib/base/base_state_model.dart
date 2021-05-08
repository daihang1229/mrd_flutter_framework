///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:02:46
/// FilePath: /mrd_flutter_framworks/lib/base/base_state_model.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import 'page_state.dart';

///1、接受数据传递参数
///2、控制界面显示状态
///3、存储当前的context
class BaseStateModel with ChangeNotifier {
  /// 防止页面销毁后,异步任务才完成,导致报错
  bool _disposed = false;
  bool get isDisposed => _disposed;

  ///接口异常消息内容
  String _errorMessage = "";
  String get errorMessage => _errorMessage;
  /// 当前的页面状态;
  PageState _pageState;
  ///环境变量
  BuildContext context;
  ///接收参数
  Map mParams;
  /// 根据状态构造
  /// 子类可以在构造函数指定需要的页面状态
  BaseStateModel({PageState viewState})
      : _pageState = viewState ?? PageState.SUCCESS {
    debugPrint('ViewStateModel---constructor--->$runtimeType');
  }

  ///是否关联第一针，关联第一针之后更新状态才生效，默认是关联的不计较，但pageState默认不关联的，当第一针渲染之后才更新界面。
  bool _attachFirstFrame = true;
  // bool get attachFirstFrame => _attachFirstFrame;
  set attachFirstFrame(bool value) {
    _attachFirstFrame = value;
  }

  /*
   * 初始化数据
   */
  @mustCallSuper
  void init(Map params) {
    this.mParams = params??{};
  }
  /*
   * 初始化加载异步数据
   */
  @mustCallSuper
  void initLoadData() async{

  }

  /// ViewState
  PageState get pageState => _pageState;

  set pageState(PageState pageState) {
    _pageState = pageState;
    notifyListeners();
  }

  //获取当前model状态
  bool get isIdle => pageState == PageState.IDLE;

  bool get isLoading => pageState == PageState.LOADING;

  bool get isSuccess => pageState == PageState.SUCCESS;

  bool get isEmpty => pageState == PageState.EMPTY;

  bool get isError => pageState == PageState.ERROR;

  bool get isErrorUnNetWork => pageState == PageState.ERROR_NO_CONNECT;
  /// set
  void setIdle() {
    pageState = PageState.IDLE;
  }

  void setLoading() {
    pageState = PageState.LOADING;
  }

  void setSuccess() {
    pageState = PageState.SUCCESS;
  }


  void setEmpty() {
    pageState = PageState.EMPTY;
  }

  void setError(String message) {
    _errorMessage = message?? JDConstants.frame_wrong_data_text ;
    pageState = PageState.ERROR;
  }

   void setNetError({String message}) {
    _errorMessage = message?? JDConstants.frame_net_error_text ;
    pageState = PageState.ERROR_NO_CONNECT;
  }

  // void onError(ViewStateError viewStateError) {}

  /// 用于让子类去实现的初始化方法
  void onCreate() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onCreate()');
      return true;
    }());
  }

  /// 用于让子类去实现的不可见变为可见时的方法
  void onResume() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onResume()');
      return true;
    }());
  }

  /// 用于让子类去实现的可见变为不可见时调用的方法。
  void onPause() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onPause()');
      return true;
    }());
  }

  /// 用于让子类去实现的销毁方法。
  void onDestroy() {
    assert(() {
      debugPrint('${this.runtimeType.toString()} --> onDestroy()');
      return true;
    }());
  }

  @override
  void notifyListeners() {
    if (!_disposed && _attachFirstFrame) {
      super.notifyListeners();
    }
  }

  @override
  @mustCallSuper
  void dispose() {
    _disposed = true;
    // context = null;
    debugPrint('view_state_model dispose -->$runtimeType');
    super.dispose();
  }

  @override
  String toString() {
    return 'BaseStateModel{_disposed: $_disposed, _pageState: $_pageState, context: $context, params: $mParams}';
  }
}
