part of jd.mrd_flutter_frameworks;

typedef void OnTabReflashHandler();

class EmptyWidget extends StatelessWidget{

  final OnTabReflashHandler onTabReflashHandler;
  final String text;
  final String buttonText;
  final String imagePath;
  final String imagePackage;
  const EmptyWidget({this.onTabReflashHandler,this.text = '当前无数据',this.buttonText = '点击刷新',
    this.imagePath = 'images/no_date_task_icon.png',this.imagePackage = 'mrd_flutter_framworks'});

  @override
  Widget build(BuildContext context) {
    Widget ratings = new Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.white,
      alignment: Alignment.center,
      child: ListView.builder(
          shrinkWrap:true,
          itemCount:3,
          physics:NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index){
            if(index == 0) {
              return Container(
                width: double.infinity,
                height: 200.0,
                child: new Image.asset(
                  imagePath,package: imagePackage,
                  height: 200.0,
                ),
              );
            } else if(index == 1){
              return new Container(
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: new Text(text,style: new TextStyle(fontSize: 12.0,color: Colors.black45,)),
              );
            } else if(index == 2) {
              return new Container(
                  child: new TextButton(
                    textContent: buttonText,
                    onTapHandler: onTabReflashHandler,
                  ),
                  margin: const EdgeInsets.only(top: 15.0,left: 130.0,right: 130.0)
              );
            } else {
              return Container();
            }
          }),
    );

    return ratings;
  }
}