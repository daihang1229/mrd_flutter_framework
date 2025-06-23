///
/// Author: liyanjun43@jd.com
/// Date: 2020-07-06 11:33:48
/// FilePath: /mrd_flutter_framworks/lib/common/base_frame_dto.dart
/// Description: 基础框架数据传输对象，用于管理UI状态和数据
///
part of jd.mrd_flutter_frameworks;

/// JDBaseFrameDto - 基础框架数据传输对象
///
/// 用于管理UI状态和数据，提供不同UI状态的切换方法
/// 泛型T表示包含的数据类型
///
/// 核心功能:
/// - 管理UI状态（加载中、内容展示、无数据、网络错误等）
/// - 存储和提供数据访问
/// - 提供状态切换方法
///
/// 使用场景:
/// - 页面状态管理
/// - 数据加载状态控制
/// - 错误状态展示
class JDBaseFrameDto<T> {
  /// UI状态
  ///
  /// 控制页面显示的状态，如加载中、内容展示、无数据等
  UIState _uiState = UIState.STATE_LOADING;

  /// 获取当前UI状态
  UIState get uiState => _uiState;

  /// 消息内容
  ///
  /// 用于显示提示信息、错误信息等
  String message = '';

  /// 是否显示按钮
  ///
  /// 控制某些状态下是否显示操作按钮
  bool _showButton = true;

  /// 获取是否显示按钮
  bool get showButton => _showButton;

  /// 数据内容
  ///
  /// 存储泛型T类型的数据
  T? data;

  /// 构造函数
  ///
  /// 创建指定UI状态和数据的DTO对象
  ///
  /// 参数:
  /// - uiState: UIState UI状态
  /// - data: T? 数据内容
  JDBaseFrameDto(this._uiState, {required this.data});

  /// 初始化构造函数
  ///
  /// 创建加载中状态的DTO对象
  JDBaseFrameDto.init() {
    _uiState = UIState.STATE_LOADING;
  }

  /// 内容构造函数
  ///
  /// 创建内容展示状态的DTO对象
  JDBaseFrameDto.content() {
    _uiState = UIState.STATE_CONTENT;
  }

  /// 切换到无数据状态
  ///
  /// 将UI状态设置为无数据状态
  void showNoDateWidget() {
    _uiState = UIState.STATE_NO_DATE;
  }

  /// 切换到无数据且显示按钮状态
  ///
  /// 将UI状态设置为无数据且显示按钮状态
  void showNoDateAndBtnWidget() {
    _uiState = UIState.STATE_NO_DATA_BUTTON;
  }

  /// 切换到网络错误状态
  ///
  /// 将UI状态设置为网络错误状态
  void showNetErrorWidget() {
    _uiState = UIState.STATE_NET_ERROR;
  }

  /// 切换到内容展示状态
  ///
  /// 将UI状态设置为内容展示状态
  void showContentWidget() {
    _uiState = UIState.STATE_CONTENT;
  }

  /// 切换到加载中状态
  ///
  /// 将UI状态设置为加载中状态
  void showLoadingWidget() {
    _uiState = UIState.STATE_LOADING;
  }

  /// 切换到消息展示状态
  ///
  /// 将UI状态设置为消息展示状态，可选择是否显示按钮
  ///
  /// 参数:
  /// - message: String 要显示的消息内容
  /// - isNoButton: bool 是否不显示按钮，默认为false（显示按钮）
  void showMessageWidget(String message, {bool isNoButton = false}) {
    this.message = message;
    if (isNoButton == true) {
      _uiState = UIState.STATE_SHOW_MESSAGE_NO_BUTTON;
    } else {
      _uiState = UIState.STATE_SHOW_MESSAGE;
    }
  }

  /// 切换到无图片消息展示状态
  ///
  /// 将UI状态设置为无图片消息展示状态，可选择是否显示按钮
  ///
  /// 参数:
  /// - message: String 要显示的消息内容
  /// - showButton: bool 是否显示按钮，默认为true
  void showMessageNoImageWidget(
      {required String message, bool showButton = true}) {
    this.message = message;
    _showButton = showButton;
    _uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
  }

  /// 切换到半透明加载状态
  ///
  /// 将UI状态设置为半透明加载状态，通常用于页面局部刷新
  void showLoadingTranslucenceWidget() {
    _uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
  }
}
