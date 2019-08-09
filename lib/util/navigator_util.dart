part of jd.mrd_flutter_frameworks;
///https://juejin.im/post/5be2d6546fb9a049be5cf6d5
class NavigatorUtil {
  static Future pushPage(BuildContext context, Widget page,
      {String routeSettingName}) {
    if (context == null || page == null) return null;
    return Navigator.push(
        context,
        new cupertino.CupertinoPageRoute<void>(
            settings: RouteSettings(name: routeSettingName),
            builder: (ctx) => page));
  }

  static Future pushReplacement(BuildContext context, Widget page,
      {String routeSettingName}) {
    return Navigator.of(context).pushReplacement(new cupertino.CupertinoPageRoute<void>(
        settings: RouteSettings(name: routeSettingName),
        builder: (ctx) => page));
  }

  static Future pushAndRemoveUntil(BuildContext context, Widget page,
      {String routeSettingName}) {
    return Navigator.of(context).pushAndRemoveUntil(
        new cupertino.CupertinoPageRoute<void>(
            settings: RouteSettings(name: routeSettingName),
            builder: (ctx) => page),
        (Route<dynamic> route) => false);
  }

  ///从深层次界面再次回到主界面
  static void jumpToMain(BuildContext context,String homePageIdentifying) {
    Navigator.popUntil(context, ModalRoute.withName(homePageIdentifying));
  }
}
