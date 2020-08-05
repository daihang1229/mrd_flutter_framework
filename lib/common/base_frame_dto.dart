///
/// Author: liyanjun43@jd.com
/// Date: 2020-07-06 11:33:48
/// FilePath: /mrd_flutter_framworks/lib/common/base_frame_dto.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;

/// Author: hele40
/// Date: 2020/6/16
/// LastEditTime:2020/6/16
/// Description:jd_base_frame_dto

class JDBaseFrameDto<T> {
  UIState _uiState;

  UIState get uiState => _uiState;

  String message = '';

  bool _showButton = true;

  bool get showButton => _showButton;

  T data;

  JDBaseFrameDto(this._uiState,{@required this.data});

  JDBaseFrameDto.init() {
    _uiState = UIState.STATE_LOADING;
  }

  JDBaseFrameDto.content(){
    _uiState = UIState.STATE_CONTENT;
  }

  void showNoDateWidget() {
    _uiState = UIState.STATE_NO_DATE;
  }

  void showNoDateAndBtnWidget() {
    _uiState = UIState.STATE_NO_DATA_BUTTON;
  }


  void showNetErrorWidget() {
    _uiState = UIState.STATE_NET_ERROR;
  }

  void showContentWidget() {
    _uiState = UIState.STATE_CONTENT;
  }

  void showLoadingWidget() {
    _uiState = UIState.STATE_LOADING;
  }

  void showMessageWidget(String message,{bool isNoButton = false}) {
    this.message = message;
    if (isNoButton == true) {
      _uiState = UIState.STATE_SHOW_MESSAGE_NO_BUTTON;
    }else{
      _uiState = UIState.STATE_SHOW_MESSAGE;
    }
  }
  

  void showMessageNoImageWidget({@required String message, bool showButton = true}) {
    this.message = message;
    this._showButton = showButton;
    _uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
  }

  void showLoadingTranslucenceWidget() {
    _uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
  }
}
