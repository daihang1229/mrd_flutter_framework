part of jd.mrd_flutter_frameworks;


///通用appBar
createCommonAppBar(String title,
    {VoidCallback onBack,
      Color color = const Color(0xff404040),
      double fontSize = 16.0,
      bool centerTitle = false,
      List<Widget> actions = const []}) {
  return AppBar(
    automaticallyImplyLeading: false,
    actions: actions,
    brightness: Brightness.light,
    titleSpacing: 0,
    elevation: 0.0,
    title: Builder(builder: (context){
      return InkWell(child: Container(height: MediaQuery.of(context).size.height, padding: EdgeInsets.only(left: 5,right: 5), child: Row(mainAxisSize: MainAxisSize.min, children: <Widget>[
        Image.asset(
          'images/back_btn_icon.png',
          package: 'mrd_flutter_framworks',
          alignment: Alignment.centerLeft,
        ),
        SizedBox(width: 3,),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: fontSize,
          ),
        )
      ],),), onTap: onBack ?? () => Navigator.of(context).pop());
    }),
    centerTitle: centerTitle,
    backgroundColor: Color(0xffffffff),
  );
}

///通用title居中显示的appBar
createCommonTitleCenterAppBar(String title,
    {VoidCallback onBack,
      Color color = const Color(0xff404040),
      double fontSize = 16.0,
      bool centerTitle = false,
      List<Widget> actions = const []}) {
  return AppBar(
    elevation: 0.0,
    actions: actions,
    title: Builder(builder: (context){
      return new Text(
        title,
        style: new TextStyle(
          fontSize: 18.0,
          color: Color(0xff404040),
          fontWeight: FontWeight.bold,
        ),
      );
    }),
    brightness: Brightness.dark,
    backgroundColor: Color(0xffffffff),
    centerTitle: true,
    leading: Builder(builder: (context){
      return new GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.pop(context);
        },
        child: new Container(
          height: double.infinity,
          alignment: Alignment.center,
          padding: const EdgeInsets.only(left: 7.7),
          child: new Row(
            children: <Widget>[
              Image.asset(
                'images/back_btn_icon.png', package: 'individual_driver',),
              new Text(
                '返回',
                style: new TextStyle(
                  fontSize: 16.0,
                  color: Color(0xff404040),
                ),
              )
            ],
          ),
        ),
      );
    }),

  );
}

///分割线
createDividerLine({
  double left = 0.0,
  double right = 0.0,
  double top = 0.0,
  double bottom = 0.0,
}) {
  return new Container(
    margin: EdgeInsets.only(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
    ),
    height: 0.5,
    width: double.infinity,
    color: Color.fromRGBO(0, 0, 0, 0.15),
  );
}



