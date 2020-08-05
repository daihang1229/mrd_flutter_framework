part of jd.mrd_flutter_frameworks;



enum UIState{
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

typedef void RefreshOperationHandler();
//typedef bool ContentMessageCallBack(JDRespone resp);
typedef void LoadingCallBack();
typedef void ErrorCallBack(var errorMessage);

class JDBaseFrame {
  UIState uiState = UIState.STATE_LOADING;
  State myState;
  RefreshOperationHandler refreshOperationHandler;
  String message = '';
  bool showButton = true;
  int requestMode;
  final String text;
  final String buttonText;
  final String noDataImagePath;
  final String noDataImagePackage;
  final String netErrorText = '世界上最遥远的距离是没有网！';

  JDBaseFrame(this.myState,this.refreshOperationHandler,{this.text = '当前无数据',this.buttonText = '点击刷新',
    this.noDataImagePath = 'images/no_date_task_icon.png',this.noDataImagePackage = 'mrd_flutter_framworks'});

  void showNoDateWidget(){
    if(!myState.mounted){
      return;
    }
    myState.setState((){
      uiState = UIState.STATE_NO_DATE;
    });
  }

  void showNetErrorWidget(){
    if(!myState.mounted){
      return;
    }
    myState.setState((){
      uiState = UIState.STATE_NET_ERROR;
    });
  }

  void showContentWidget(){
    print("");
    if(!myState.mounted){
      return;
    }
    myState.setState((){
      uiState = UIState.STATE_CONTENT;
    });
  }

  void showLoadingWidget(){
    if(!myState.mounted){
      return;
    }
    myState.setState((){
      uiState = UIState.STATE_LOADING;
    });
  }

  void showMessageWidget(String message){
    if(!myState.mounted){
      return;
    }

    this.message = message;
//    this.showButton = showButton;
    myState.setState((){
      uiState = UIState.STATE_SHOW_MESSAGE;
    });
  }

  void showMessageNoImageWidget(String message,bool showButton){
    if(!myState.mounted){
      return;
    }

    this.message = message;
    this.showButton = showButton;
    myState.setState((){
      uiState = UIState.STATE_SHOW_MESSAGE_NO_IMAGE;
    });
  }

  void showLoadingTranslucenceWidget(){
    if(!myState.mounted){
      return;
    }

    myState.setState((){
      uiState = UIState.STATE_SHOW_TRANSLUCENCE_LOADING;
    });
  }

  Widget buidStateWidget(Widget contentWidget){
    switch(uiState){
      case UIState.STATE_CONTENT:
        return contentWidget;
        break;
      case UIState.STATE_NO_DATE:
        return new EmptyWidget(onTabReflashHandler: refreshOperationHandler,text: text,buttonText: buttonText,imagePath: noDataImagePath,imagePackage: noDataImagePackage,);
        break;
      case UIState.STATE_NO_DATA_BUTTON:
        return new EmptyWidget(onTabReflashHandler: refreshOperationHandler,text: text,buttonText: buttonText,imagePath: noDataImagePath,imagePackage: noDataImagePackage,isNoButton: true,);
        break;  
      case UIState.STATE_NET_ERROR:
        return new NetErrorWidget(onTabReflashHandler: refreshOperationHandler,text: netErrorText,);
        break;
      case UIState.STATE_LOADING:
        return new LoadingWidget();
        break;
      case UIState.STATE_SHOW_MESSAGE:
        return new ShowMessageEmptyWidget(text:this.message,onTabReflashHandler:refreshOperationHandler);
        break;
       case UIState.STATE_SHOW_MESSAGE_NO_BUTTON:
        return new ShowMessageEmptyWidget(text:this.message,onTabReflashHandler:refreshOperationHandler,isNoButton:true);
        break;  
      case UIState.STATE_SHOW_MESSAGE_NO_IMAGE:
        return new ShowMessageNoImageEmptyWidget(this.message,this.showButton,refreshOperationHandler);
        break;
      case UIState.STATE_SHOW_TRANSLUCENCE_LOADING:
        return new LoadingTranslucenceWidget(contentWidget);
        break;
    }
    return null;
  }

  void setupWithDto(JDBaseFrameDto dto){
    uiState = dto.uiState;
    message = dto.message;
    showButton = dto.showButton;
  }
}

