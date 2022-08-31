///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/jd_base_frame.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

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

typedef void LoadingCallBack();
typedef void ErrorCallBack(var errorMessage);

class JDBaseFrame {
  final State myState;

  final OnTapHandler? onTapHandler;

  //无数据提示文字
  final String noDataText;

  //请求错误提示文字
  final String wrongDataText;

  //网络错误提示
  final String netErrorText;

  //按钮文字
  final String buttonText;

  //无数据的图片地址
  final String noDataImagePath;
  final String noDataImagePackage;

  //请求错误的图片地址
  final String wrongDataImagePath;
  final String wrongDataImagePackage;

  //网络错误的图片地址
  final String netErrorImagePath;
  final String netErrorImagePackage;

  UIState uiState = UIState.STATE_LOADING;
  String message = '';
  bool showButton = true;
  int? requestMode;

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
        this.buttonText = JDConstants.frame_button_text});

  void showNoDateWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_NO_DATE;
    });
  }

  void showNetErrorWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  void showContentWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_CONTENT;
    });
  }

  void showLoadingWidget() {
    if (!myState.mounted) {
      return;
    }
    // ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_LOADING;
    });
  }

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

  void showLoadingTranslucenceWidget() {
    if (!myState.mounted) {
      return;
    }
// ignore: invalid_use_of_protected_member
    myState.setState(() {
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  Widget buildStateWidgetBuilder(ContentWidgetBuilder builder){
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return builder();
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
        return LoadingWidget();
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: buttonText,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: this.showButton ? buttonText : "",
        );
      case UIState.STATE_SHOW_TRANSLUCENCE_LOADING:
        return LoadingTranslucenceWidget(builder());
    }
  }

  Widget buidStateWidget(Widget contentWidget) {
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return contentWidget;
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
        return LoadingWidget();
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: buttonText,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: this.showButton ? buttonText : "",
        );
      case UIState.STATE_SHOW_TRANSLUCENCE_LOADING:
        return LoadingTranslucenceWidget(contentWidget);
    }
  }

  void setupWithDto(JDBaseFrameDto dto) {
    uiState = dto.uiState;
    message = dto.message;
    showButton = dto.showButton;
  }
}

typedef ContentWidgetBuilder = Widget Function();
