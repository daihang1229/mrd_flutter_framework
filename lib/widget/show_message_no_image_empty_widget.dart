part of jd.mrd_flutter_frameworks;

/*
  设置提示语的空页面,可以设置有刷新界面按钮和无按钮
 */

class ShowMessageNoImageEmptyWidget extends StatelessWidget {
  final RefreshOperationHandler onTabReflashHandler;

  String message;
  bool isShowButton;

  ShowMessageNoImageEmptyWidget(this.message, this.isShowButton, this.onTabReflashHandler);

  @override
  Widget build(BuildContext context) {
    if (message != null && message.length > 50) {
      message = '接口返回异常';
    }
    Widget noButtonWidget = new Container(
      padding: EdgeInsets.all(20.0.w),
      color: Colors.white,
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          new Container(
            child: new Text(
              message == null ? '接口返回异常' : message,
              style: new TextStyle(
                fontSize: FontSize.font_ssp12,
                color: Colors.black45,
              ),
              maxLines: 10,
            ),
          ),
        ],
      ),
    );

    Widget showButtonWidget = new Container(
      padding: EdgeInsets.all(20.0.w),
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          new Container(
            child: new Text(
              message == null ? '接口返回异常' : message,
              maxLines: 10,
              style: new TextStyle(
                fontSize: FontSize.font_sp12,
                color: Colors.black45,
              ),
            ),
          ),
          new Container(
            child: new GestureDetector(
              onTap: onTabReflashHandler,
              child: new Text(
                "点击刷新",
                style: new TextStyle(
                  fontSize: FontSize.font_sp12,
                  color: Colors.black45,
                ),
              ),
            ),
            margin: EdgeInsets.all(30.0.w),
          ),
        ],
      ),
    );

    return new Scaffold(
        body: new Container(
      color: Colors.white,
      child: new Center(
        child: isShowButton ? showButtonWidget : noButtonWidget,
      ),
    ));
  }
}
