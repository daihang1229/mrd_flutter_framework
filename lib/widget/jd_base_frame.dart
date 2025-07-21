///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/jd_base_frame.dart
/// Description: 基础页面框架组件，提供统一的页面状态管理和UI展示
///
part of '../mrd_flutter_framworks.dart';

/// UIState - 页面UI状态枚举
///
/// 定义页面可能的各种UI状态，用于控制页面显示内容
///
/// 枚举值:
/// - STATE_LOADING: 加载中状态，显示加载动画
/// - STATE_CONTENT: 内容状态，显示正常内容
/// - STATE_NET_ERROR: 网络错误状态，显示网络错误提示
/// - STATE_NO_DATE: 无数据状态，显示无数据提示
/// - STATE_NO_DATA_BUTTON: 无数据状态(无按钮)，显示无数据提示但不显示按钮
/// - STATE_SHOW_MESSAGE: 显示消息状态，显示自定义消息和按钮
/// - STATE_SHOW_MESSAGE_NO_BUTTON: 显示消息状态(无按钮)，显示自定义消息但不显示按钮
/// - STATE_SHOW_MESSAGE_NO_IMAGE: 显示消息状态(无图片)，显示自定义消息但不显示图片
/// - STATE_SHOW_TRANSLUCENCE_LOADING: 半透明加载状态，在内容上方显示半透明加载动画
enum UIState {
  STATE_LOADING,
  STATE_CONTENT,
  STATE_NET_ERROR,
  STATE_NO_DATE,
  STATE_NO_DATA_BUTTON,
  STATE_SHOW_MESSAGE,
  STATE_SHOW_MESSAGE_NO_BUTTON,
  STATE_SHOW_MESSAGE_NO_IMAGE,
  STATE_SHOW_TRANSLUCENCE_LOADING
}

/// 加载回调函数类型
///
/// 用于触发加载操作的回调函数
typedef LoadingCallBack = void Function();

/// 错误回调函数类型
///
/// 用于处理错误信息的回调函数
///
/// 参数:
/// - errorMessage: 错误信息
typedef void ErrorCallBack(var errorMessage);

/// JDBaseFrame - 基础页面框架类
///
/// 提供统一的页面状态管理和UI展示，支持:
/// - 多种页面状态切换(加载中、内容、错误、无数据等)
/// - 自定义提示文本和图片
/// - 错误重试机制
/// - 半透明加载效果
///
/// 使用场景:
/// - 需要统一管理页面状态的场景
/// - 需要处理网络请求状态的页面
/// - 需要展示加载、错误、无数据等状态的页面
class JDBaseFrame {
  /// 关联的State对象
  ///
  /// 用于触发UI更新
  final State myState;

  /// 点击事件处理器
  ///
  /// 用于处理异常状态下的点击事件(如刷新按钮点击)
  final OnTapHandler? onTapHandler;

  /// 无数据提示文字
  ///
  /// 当页面无数据时显示的提示文本
  final String noDataText;

  /// 请求错误提示文字
  ///
  /// 当请求出错时显示的提示文本
  final String wrongDataText;

  /// 网络错误提示文字
  ///
  /// 当网络错误时显示的提示文本
  final String netErrorText;

  /// 按钮文字
  ///
  /// 异常状态下按钮显示的文本(如"点击刷新")
  final String buttonText;

  /// 无数据状态图片路径
  final String noDataImagePath;

  /// 无数据状态图片所在包名
  final String noDataImagePackage;

  /// 请求错误状态图片路径
  final String wrongDataImagePath;

  /// 请求错误状态图片所在包名
  final String wrongDataImagePackage;

  /// 网络错误状态图片路径
  final String netErrorImagePath;

  /// 网络错误状态图片所在包名
  final String netErrorImagePackage;

  /// loading背景颜色
  final Color? loadingBgColor;

  /// 当前UI状态
  ///
  /// 控制页面显示的内容
  UIState uiState = UIState.STATE_LOADING;

  /// 自定义消息文本
  ///
  /// 用于显示自定义消息
  String message = '';

  /// 是否显示按钮
  ///
  /// 控制异常状态下是否显示按钮
  bool showButton = true;

  /// 请求模式
  ///
  /// 用于标识当前请求的模式
  int? requestMode;

  /// 构造函数
  ///
  /// 创建一个基础页面框架对象，用于管理页面状态和UI展示
  ///
  /// 参数:
  /// - myState: 关联的State对象，用于触发UI更新
  /// - onTapHandler: 点击事件处理器，用于处理异常状态下的点击事件
  /// - noDataText: 无数据提示文字，默认为JDConstants.frame_no_data_text
  /// - wrongDataText: 请求错误提示文字，默认为JDConstants.frame_wrong_data_text
  /// - netErrorText: 网络错误提示文字，默认为JDConstants.frame_net_error_text
  /// - noDataImagePath: 无数据状态图片路径，默认为JDConstants.frame_no_data_image_path
  /// - noDataImagePackage: 无数据状态图片所在包名，默认为JDConstants.frame_image_package
  /// - wrongDataImagePath: 请求错误状态图片路径，默认为JDConstants.frame_wrong_data_image_path
  /// - wrongDataImagePackage: 请求错误状态图片所在包名，默认为JDConstants.frame_image_package
  /// - netErrorImagePath: 网络错误状态图片路径，默认为JDConstants.frame_net_error_image_path
  /// - netErrorImagePackage: 网络错误状态图片所在包名，默认为JDConstants.frame_image_package
  /// - buttonText: 按钮文字，默认为JDConstants.frame_button_text
  JDBaseFrame(this.myState, this.onTapHandler,
      {this.noDataText = JDConstants.frame_no_data_text,
      this.wrongDataText = JDConstants.frame_wrong_data_text,
      this.netErrorText = JDConstants.frame_net_error_text,
      this.noDataImagePath = JDConstants.frame_no_data_image_path,
      this.noDataImagePackage = JDConstants.frame_image_package,
      this.wrongDataImagePath = JDConstants.frame_wrong_data_image_path,
      this.wrongDataImagePackage = JDConstants.frame_image_package,
      this.netErrorImagePath = JDConstants.frame_net_error_image_path,
      this.netErrorImagePackage = JDConstants.frame_image_package,
      this.buttonText = JDConstants.frame_button_text,
      this.loadingBgColor,
      });

  /// 显示无数据状态
  ///
  /// 将页面状态切换为无数据状态，显示无数据提示和按钮
  /// 在调用前会检查State是否已挂载，避免异常
  void showNoDateWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_NO_DATE;
    });
  }

  /// 显示网络错误状态
  ///
  /// 将页面状态切换为网络错误状态，显示网络错误提示和按钮
  /// 在调用前会检查State是否已挂载，避免异常
  void showNetErrorWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  /// 显示内容状态
  ///
  /// 将页面状态切换为内容状态，显示正常内容
  /// 在调用前会检查State是否已挂载，避免异常
  void showContentWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_CONTENT;
    });
  }

  /// 显示加载中状态
  ///
  /// 将页面状态切换为加载中状态，显示加载动画
  /// 在调用前会检查State是否已挂载，避免异常
  void showLoadingWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_LOADING;
    });
  }

  /// 显示消息状态
  ///
  /// 将页面状态切换为显示消息状态，显示自定义消息和按钮
  /// 在调用前会检查State是否已挂载，避免异常
  ///
  /// 参数:
  /// - message: 要显示的自定义消息
  void showMessageWidget(String message) {
    if (!myState.mounted) {
      return;
    }

    this.message = message;
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_SHOW_MESSAGE;
    });
  }

  /// 显示无图片消息状态
  ///
  /// 将页面状态切换为无图片消息状态，显示自定义消息，可控制是否显示按钮
  /// 在调用前会检查State是否已挂载，避免异常
  ///
  /// 参数:
  /// - message: 要显示的自定义消息
  /// - showButton: 是否显示按钮
  void showMessageNoImageWidget(String message, bool showButton) {
    if (!myState.mounted) {
      return;
    }
    this.message = message;
    this.showButton = showButton;
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
    });
  }

  /// 显示半透明加载状态
  ///
  /// 将页面状态切换为半透明加载状态，在内容上方显示半透明加载动画
  /// 在调用前会检查State是否已挂载，避免异常
  void showLoadingTranslucenceWidget() {
    if (!myState.mounted) {
      return;
    }
// ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  /// 构建状态组件
  ///
  /// 根据当前UI状态构建对应的组件
  ///
  /// 参数:
  /// - contentWidget: 内容状态下显示的组件
  /// - builder: 自定义内容构建器，优先级高于contentWidget
  ///
  /// 返回值:
  /// - Widget 根据当前状态构建的组件
  Widget buidStateWidget(Widget contentWidget,
      {ContentWidgetBuilder? builder}) {
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return builder?.call() ?? contentWidget;
      case UIState.STATE_NO_DATE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: noDataText,
          buttonText: buttonText,
          imagePath: noDataImagePath,
          imagePackage: noDataImagePackage,
        );
      case UIState.STATE_NO_DATA_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: noDataText,
          imagePath: noDataImagePath,
          imagePackage: noDataImagePackage,
        );
      case UIState.STATE_NET_ERROR:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: netErrorText,
          buttonText: buttonText,
          imagePath: netErrorImagePath,
          imagePackage: netErrorImagePackage,
        );
      case UIState.STATE_LOADING:
        return LoadingWidget(bgColor: loadingBgColor);
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? wrongDataText
              : message,
          buttonText: buttonText,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? wrongDataText
              : message,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? wrongDataText
              : message,
          buttonText: showButton ? buttonText : "",
        );
      case UIState.STATE_SHOW_TRANSLUCENCE_LOADING:
        return LoadingTranslucenceWidget(contentWidget);
    }
  }

  /// 使用DTO设置状态
  ///
  /// 通过JDBaseFrameDto对象设置页面状态
  ///
  /// 参数:
  /// - dto: 包含UI状态信息的数据传输对象
  void setupWithDto(JDBaseFrameDto dto) {
    uiState = dto.uiState;
    message = dto.message;
    showButton = dto.showButton;
  }
}

/// 内容构建器函数类型
///
/// 用于自定义构建内容组件的函数类型
///
/// 返回值:
/// - Widget 构建的内容组件
typedef ContentWidgetBuilder = Widget Function();
