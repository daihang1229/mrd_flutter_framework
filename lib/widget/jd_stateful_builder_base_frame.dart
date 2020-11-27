part of jd.mrd_flutter_frameworks;

typedef void RefreshOperationHandler();

class JDStatefulBuilderBaseFrame {
  UIState uiState = UIState.STATE_LOADING;
  StateSetter myState;
  RefreshOperationHandler refreshOperationHandler;
  String message = '';
  bool showButton = true;
  int requestMode;

  void showNoDateWidget() {
    myState(() {
      uiState = UIState.STATE_NO_DATE;
    });
  }

  void showNetErrorWidget() {
    myState(() {
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  void showContentWidget() {
    myState(() {
      uiState = UIState.STATE_CONTENT;
    });
  }

  void showLoadingWidget() {
    myState(() {
      uiState = UIState.STATE_LOADING;
    });
  }

  void showMessageWidget(String message) {
    this.message = message;
    myState(() {
      uiState = UIState.STATE_SHOW_MESSAGE;
    });
  }

  void showMessageNoImageWidget(String message, bool showButton) {
    this.message = message;
    this.showButton = showButton;
    myState(() {
      uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
    });
  }

  void showLoadingTranslucenceWidget() {
    myState(() {
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  Widget buidStateWidget(Widget contentWidget, UIState uiState, StateSetter myState, OnTapHandler onTapHandler) {
    this.uiState = uiState;
    this.myState = myState;
    this.refreshOperationHandler = refreshOperationHandler;
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return contentWidget;
        break;
      case UIState.STATE_NO_DATE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_no_data_text,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_no_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );
        break;
      case UIState.STATE_NO_DATA_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_no_data_text,
          imagePath: JDConstants.frame_no_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );
        break;
      case UIState.STATE_NET_ERROR:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: JDConstants.frame_net_error_text,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_net_error_image_path,
          imagePackage: JDConstants.frame_image_package,
        );
        break;
      case UIState.STATE_LOADING:
        return LoadingWidget();
        break;
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? JDConstants.frame_wrong_data_text : this.message,
          buttonText: JDConstants.frame_button_text,
          imagePath: JDConstants.frame_wrong_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );
        break;
      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? JDConstants.frame_wrong_data_text : this.message,
          imagePath: JDConstants.frame_wrong_data_image_path,
          imagePackage: JDConstants.frame_image_package,
        );
        break;
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? JDConstants.frame_wrong_data_text : this.message,
          buttonText: this.showButton ? JDConstants.frame_button_text : "",
        );
        break;
      case UIState.STATE_SHOW_TRANSLUCENCE_LOADING:
        return LoadingTranslucenceWidget(contentWidget);
        break;
    }
    return null;
  }

  void setupWithDto(JDBaseFrameDto dto) {
    uiState = dto.uiState;
    message = dto.message;
    showButton = dto.showButton;
  }
}
