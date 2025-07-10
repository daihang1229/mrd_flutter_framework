///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/jd_stateful_builder_base_frame.dart
/// Description: 基于StatefulBuilder的页面框架，提供统一的页面状态管理
///
part of '../mrd_flutter_framworks.dart';

/// JDStatefulBuilderBaseFrame - 基于StatefulBuilder的页面框架类
///
/// 提供基于StatefulBuilder的页面状态管理功能，支持:
/// - 多种页面状态切换(加载中、内容、错误、无数据等)
/// - 自定义提示文本和图片
/// - 错误重试机制
/// - 半透明加载效果
///
/// 使用场景:
/// - 需要在StatefulBuilder中管理页面状态的场景
/// - 需要处理网络请求状态的页面
/// - 需要展示加载、错误、无数据等状态的页面
class JDStatefulBuilderBaseFrame {
  /// 当前UI状态
  ///
  /// 控制页面显示的内容
  UIState uiState = UIState.STATE_LOADING;

  /// 状态更新函数
  ///
  /// 用于触发UI更新
  StateSetter? myState;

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

  /// 显示无数据状态
  ///
  /// 将页面状态切换为无数据状态，显示无数据提示和按钮
  void showNoDateWidget() {
    myState!(() {
      uiState = UIState.STATE_NO_DATE;
    });
  }

  /// 显示网络错误状态
  ///
  /// 将页面状态切换为网络错误状态，显示网络错误提示和按钮
  void showNetErrorWidget() {
    myState!(() {
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  /// 显示内容状态
  ///
  /// 将页面状态切换为内容状态，显示正常内容
  void showContentWidget() {
    myState!(() {
      uiState = UIState.STATE_CONTENT;
    });
  }

  /// 显示加载中状态
  ///
  /// 将页面状态切换为加载中状态，显示加载动画
  void showLoadingWidget() {
    myState!(() {
      uiState = UIState.STATE_LOADING;
    });
  }

  /// 显示消息状态
  ///
  /// 将页面状态切换为显示消息状态，显示自定义消息和按钮
  ///
  /// 参数:
  /// - message: 要显示的自定义消息
  void showMessageWidget(String message) {
    this.message = message;
    myState!(() {
      uiState = UIState.STATE_SHOW_MESSAGE;
    });
  }

  /// 显示无图片消息状态
  ///
  /// 将页面状态切换为无图片消息状态，显示自定义消息，可控制是否显示按钮
  ///
  /// 参数:
  /// - message: 要显示的自定义消息
  /// - showButton: 是否显示按钮
  void showMessageNoImageWidget(String message, bool showButton) {
    this.message = message;
    this.showButton = showButton;
    myState!(() {
      uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
    });
  }

  /// 显示半透明加载状态
  ///
  /// 将页面状态切换为半透明加载状态，在内容上方显示半透明加载动画
  void showLoadingTranslucenceWidget() {
    myState!(() {
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  /// 构建状态组件
  ///
  /// 根据当前UI状态构建对应的组件
  ///
  /// 参数:
  /// - contentWidget: 内容状态下显示的组件
  /// - uiState: 当前UI状态
  /// - myState: 状态更新函数
  /// - onTapHandler: 点击事件处理器
  ///
  /// 返回值:
  /// - Widget 根据当前状态构建的组件
  Widget buidStateWidget(Widget contentWidget, UIState uiState,
      StateSetter myState, OnTapHandler onTapHandler) {
    this.uiState = uiState;
    this.myState = myState;
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return contentWidget;
      case UIState.STATE_NO_DATE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_no_data_text,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_no_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );

      case UIState.STATE_NO_DATA_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_no_data_text,
          imagePath: JDConstants.frame_no_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );

      case UIState.STATE_NET_ERROR:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_net_error_text,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_net_error_image_path,
          imagePackage: JDConstants.frame_image_package,
        );

      case UIState.STATE_LOADING:
        return const LoadingWidget();
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? JDConstants.frame_wrong_data_text
              : message,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_wrong_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );

      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? JDConstants.frame_wrong_data_text
              : message,
          imagePath: JDConstants.frame_wrong_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );

      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(message).isEmpty
              ? JDConstants.frame_wrong_data_text
              : message,
          buttonText: showButton ? JDConstants.frame_button_text : "",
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
