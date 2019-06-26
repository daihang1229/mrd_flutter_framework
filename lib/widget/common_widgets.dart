part of jd.mrd_flutter_frameworks;



///通用appBar
createCommonAppBar(String title,
    {VoidCallback onBack,
    Color color = Colors.black,
    double fontSize = 16.0,
    bool centerTitle = false,
    List<Widget> actions = const [],
    bool showLeading = true}) {
  return AppBar(
    leading: showLeading
        ? Builder(builder: (context) {
            return IconButton(
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                  size: 16.0,
                ),
                onPressed: onBack ?? () => Navigator.of(context).pop());
          })
        : null,
    actions: actions,
    titleSpacing: showLeading ? 0.0 : NavigationToolbar.kMiddleSpacing,
    elevation: 0.0,
    title: Text(
      title,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    ),
    centerTitle: centerTitle,
    backgroundColor: Color(0xffF9F9F9),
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



