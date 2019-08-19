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
//      padding: new EdgeInsets.all(20.0),
      color: Colors.white,
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 80.0),
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          new Expanded(child: new Container(
            child: new Image.asset(imagePath,package: imagePackage),
//              margin: const EdgeInsets.only(bottom: 10.0),
          ),),
          new Expanded(child: new Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              new Container(
                child: new Text(text,style: new TextStyle(fontSize: 12.0,color: Colors.black45,),),
              ),
              new Container(
                  child: new TextButton(
                    textContent: buttonText,
                    onTapHandler: onTabReflashHandler,
                  ),
                  margin: const EdgeInsets.only(top: 20.0)
              ),
            ],
          ),),
        ],
      ),
    );

    return ratings;
  }
}