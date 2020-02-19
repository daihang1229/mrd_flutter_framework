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



