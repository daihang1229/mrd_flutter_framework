///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 13:32:33
/// FilePath: /mrd_flutter_framworks/lib/widget/common_widgets.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

///通用appBar
PreferredSizeWidget createCommonAppBar(
  String title, {
  VoidCallback? onBack,
  Color? color,
  PreferredSizeWidget? appBarBottom,
  Color bgColor = const Color(0xffffffff),
  double? fontSize,
  bool centerTitle = false,
  List<Widget> actions = const [],
}) {
  if (color == null) {
    color = Colours.text_ff404040;
  }
  if (fontSize == null) {
    fontSize = FontSize.font_ssp16;
  }
  return JpatAppbarWidgets.createJpatCommonAppBar(
    title,
    onBack: onBack,
    color: color,
    bgColor: bgColor,
    fontSize: fontSize,
    actions: actions,
    appBarBottom: appBarBottom,
  ) as PreferredSizeWidget;
}

///通用title居中显示的appBar
PreferredSizeWidget createCommonTitleCenterAppBar(String title,
    {VoidCallback? onBack,
    Color? cor,
    double? fontSize,
    bool centerTitle = false,
    Brightness brightness = Brightness.light,
    String bgImage = 'resources/back_btn_icon.png',
    String bgImagePackage = 'individual_driver',
    Color? bgColor,
    PreferredSizeWidget? appBarBottom,
    double titleLeft = 0.0,
    bool hasBackStr = true, //是否有返回字
    List<Widget> actions = const []}) {
  if (cor == null) {
    cor = Colours.text_ff404040;
  }
  if (bgColor == null) {
    bgColor = Colors.white;
  }
  if (fontSize == null) {
    fontSize = FontSize.font_ssp18;
  }
  return JpatAppbarWidgets.jpatcreateCommonTitleCenterAppBar(
    title,
    onBack: onBack,
    color: cor,
    fontSize: fontSize,
    brightness: brightness,
    leftBackWidget: Image.asset(
      bgImage,
      package: bgImagePackage,
    ),
    bgColor: bgColor,
    titleLeft: titleLeft,
    actions: actions,
    appBarBottom: appBarBottom,
    hasBackStr: hasBackStr,
  ) as PreferredSizeWidget;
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
