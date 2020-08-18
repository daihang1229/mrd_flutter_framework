part of jd.mrd_flutter_frameworks;

class NetErrorWidget extends StatelessWidget{

  final OnTabReflashHandler onTabReflashHandler;
  final String text;
  final String buttonText;
  final String imagePath;
  final String imagePackage;
  const NetErrorWidget({this.onTabReflashHandler,this.text = '世界上最遥远的距离是没有网！',this.buttonText = '点击刷新',
    this.imagePath = 'images/no_wifi.png',this.imagePackage = 'mrd_flutter_framworks'});

  @override
  Widget build(BuildContext context) {
    Widget ratings = new Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.white,
      alignment: Alignment.center,
      padding:  EdgeInsets.only(top: 80.0.w),
      child:
      ListView.builder(
          shrinkWrap:true,
          itemCount:3,
          physics:NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index){
            if(index == 0) {
              return Container(
                width: double.infinity,
                height: 200.0.w,
                child: new Image.asset(
                  imagePath,package: imagePackage,
                  height: 200.0.w,
                ),
              );
            } else if(index == 1){
              return new Container(
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: new Text(text == null ? '接口返回异常' : text,style: new TextStyle(fontSize: FontSize.font_ssp12,color: Colors.black45,)),
              );
            } else if(index == 2) {
              return new Container(
                  child: new TextButton(
                    textContent: buttonText == null ? '' : buttonText,
                    onTapHandler: onTabReflashHandler,
                  ),
                  margin:  EdgeInsets.only(top: 15.0.w,left: 130.0.w,right: 130.0.w),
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