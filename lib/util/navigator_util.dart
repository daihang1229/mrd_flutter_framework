part of jd.mrd_flutter_frameworks;
///https://juejin.im/post/5be2d6546fb9a049be5cf6d5
class NavigatorUtil {
  ///push新的page入栈
  static Future pushPage(BuildContext context, Widget page,
      {String routeSettingName}) {
    if (context == null || page == null) return null;
    return Navigator.push(
        context,
        new cupertino.CupertinoPageRoute<void>(
            settings: RouteSettings(name: routeSettingName),
            builder: (ctx) => page));
  }
  ///push新的page入栈，并关闭掉当前页面
  static Future pushReplacement(BuildContext context, Widget page,
      {String routeSettingName}) {
    return Navigator.of(context).pushReplacement(new cupertino.CupertinoPageRoute<void>(
        settings: RouteSettings(name: routeSettingName),
        builder: (ctx) => page));
  }
  ///pop掉栈中所有的页面，并打开新的指定page
  static Future pushAndRemoveUntil(BuildContext context, Widget page,
      {String routeSettingName}) {
    return Navigator.of(context).pushAndRemoveUntil(
        new cupertino.CupertinoPageRoute<void>(
            settings: RouteSettings(name: routeSettingName),
            builder: (ctx) => page),
        (cupertino.Route<dynamic> route) => false);
  }

  ///从深层次界面再次回到指定的page
  static void popUntilToSpecifyPage(BuildContext context,String pageIdentifying) {
    Navigator.popUntil(context, ModalRoute.withName(pageIdentifying));
  }

  ///从深层次界面回到主界面
  static void popUntilToMain(BuildContext context) {
     popUntilToSpecifyPage(context, "/");
  }
}
