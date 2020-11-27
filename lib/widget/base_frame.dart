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

  final OnTapHandler onTapHandler;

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
  int requestMode;

  JDBaseFrame(this.myState, this.onTapHandler,
      {this.noDataText = '当前无数据',
      this.wrongDataText = '接口返回异常',
      this.netErrorText = '世界上最遥远的距离是没有网！',
      this.noDataImagePath = 'images/no_date_task_icon.png',
      this.noDataImagePackage = 'mrd_flutter_framworks',
      this.wrongDataImagePath = "images/no_date_task_icon.png",
      this.wrongDataImagePackage = 'mrd_flutter_framworks',
      this.netErrorImagePath = "images/no_wifi.png",
      this.netErrorImagePackage = 'mrd_flutter_framworks',
      this.buttonText = '点击刷新'});

  void showNoDateWidget() {
    if (!myState.mounted) {
      return;
    }
    myState.setState(() {
      uiState = UIState.STATE_NO_DATE;
    });
  }

  void showNetErrorWidget() {
    if (!myState.mounted) {
      return;
    }
    myState.setState(() {
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  void showContentWidget() {
    print("");
    if (!myState.mounted) {
      return;
    }
    myState.setState(() {
      uiState = UIState.STATE_CONTENT;
    });
  }

  void showLoadingWidget() {
    if (!myState.mounted) {
      return;
    }
    myState.setState(() {
      uiState = UIState.STATE_LOADING;
    });
  }

  void showMessageWidget(String message) {
    if (!myState.mounted) {
      return;
    }

    this.message = message;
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
    myState.setState(() {
      uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
    });
  }

  void showLoadingTranslucenceWidget() {
    if (!myState.mounted) {
      return;
    }

    myState.setState(() {
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  Widget buidStateWidget(Widget contentWidget) {
    switch (uiState) {
      case UIState.STATE_CONTENT:
        return contentWidget;
        break;
      case UIState.STATE_NO_DATE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: noDataText,
          buttonText: buttonText,
          imagePath: noDataImagePath,
          imagePackage: noDataImagePackage,
        );
        break;
      case UIState.STATE_NO_DATA_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: noDataText,
          imagePath: noDataImagePath,
          imagePackage: noDataImagePackage,
        );
        break;
      case UIState.STATE_NET_ERROR:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: netErrorText,
          buttonText: buttonText,
          imagePath: netErrorImagePath,
          imagePackage: netErrorImagePackage,
          topPadding: 80.0.w,
        );
        break;
      case UIState.STATE_LOADING:
        return LoadingWidget();
        break;
      case UIState.STATE_SHOW_MESSAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: buttonText,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
        break;
      case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          imagePath: wrongDataImagePath,
          imagePackage: wrongDataImagePackage,
        );
        break;
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return JdFrameAbnormalWidget(
          onTapHandler: onTapHandler,
          text: StringUtils.checkStringEmpty(this.message).isEmpty ? wrongDataText : this.message,
          buttonText: this.showButton ? buttonText : "",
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
