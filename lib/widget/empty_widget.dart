///
/// Author: liyanjun43@jd.com
/// Date: 2020-02-20 16:48:56
/// FilePath: /mrd_flutter_framworks/lib/widget/empty_widget.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

typedef void OnTabReflashHandler();

class EmptyWidget extends StatelessWidget {
  final OnTabReflashHandler onTabReflashHandler;
  final String text;
  final String buttonText;
  final String imagePath;
  final String imagePackage;
  final bool isNoButton; //是否不需要按钮
  const EmptyWidget(
      {this.onTabReflashHandler,
      this.text = '当前无数据',
      this.buttonText = '点击刷新',
      this.imagePath = 'images/no_date_task_icon.png',
      this.imagePackage = 'mrd_flutter_framworks',
      this.isNoButton = false});

  @override
  Widget build(BuildContext context) {
    Widget ratings = new Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.white,
      alignment: Alignment.center,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: this.isNoButton == true ? 2 : 3,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            if (index == 0) {
              return Container(
                width: double.infinity,
                height: 200.0.w,
                child: new Image.asset(
                  imagePath,
                  package: imagePackage,
                  height: 200.0.w,
                ),
              );
            } else if (index == 1) {
              return new Container(
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: new Text(text == null ? '接口返回异常' : text,
                    style: new TextStyle(
                      fontSize: FontSize.font_ssp12,
                      color: Colors.black45,
                    )),
              );
            } else if (index == 2) {
              return new Container(
                child: new TextButton(
                  textContent: buttonText,
                  onTapHandler: onTabReflashHandler,
                ),
                margin: EdgeInsets.only(top: 15.0.w, left: 130.0.w, right: 130.0.w),
                padding: EdgeInsets.only(bottom: 2.0.w),
              );
            } else {
              return Container();
            }
          }),
    );

    return ratings;
  }
}
