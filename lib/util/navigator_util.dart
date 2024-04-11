///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/navigator_util.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

///https://juejin.im/post/5be2d6546fb9a049be5cf6d5
class NavigatorUtil {
  static Map<String, bool> navigatorMap = {};

  ///push新的page入栈
  static Future pushPage(BuildContext? context, Widget page,
      {String? routeSettingName, Object? arguments}) {
    context = context ?? comNavigatorKey.currentContext!;
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return Future.value();
      return Navigator.push(
          context,
          cupertino.CupertinoPageRoute<void>(
              settings:
                  RouteSettings(name: routeSettingName, arguments: arguments),
              builder: (ctx) => page));
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
      return Future.value();
    }
  }

  ///push新的page入栈，并关闭掉当前页面
  static Future pushReplacement(BuildContext context, Widget page,
      {String? routeSettingName, Object? arguments}) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return Future.value();
      return Navigator.of(context).pushReplacement(
          cupertino.CupertinoPageRoute<void>(
              settings:
                  RouteSettings(name: routeSettingName, arguments: arguments),
              builder: (ctx) => page));
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
      return Future.value();
    }
  }

  ///pop掉栈中所有的页面，并打开新的指定page
  static Future pushAndRemoveUntil(BuildContext context, Widget page,
      {String? routeSettingName, Object? arguments}) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return Future.value();
      return Navigator.of(context).pushAndRemoveUntil(
          cupertino.CupertinoPageRoute<void>(
              settings:
                  RouteSettings(name: routeSettingName, arguments: arguments),
              builder: (ctx) => page),
          (cupertino.Route<dynamic> route) => false);
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
      return Future.value();
    }
    // return Navigator.of(context).pushAndRemoveUntil(
    //     cupertino.CupertinoPageRoute<void>(
    //         settings: RouteSettings(name: routeSettingName, arguments: arguments), builder: (ctx) => page),
    //     (cupertino.Route<dynamic> route) => false);
  }

  ///从深层次界面再次回到指定的page
  static void popUntilToSpecifyPage(
      BuildContext context, String pageIdentifying) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      Navigator.popUntil(context, ModalRoute.withName(pageIdentifying));
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }

  ///从深层次界面回到主界面
  static void popUntilToMain(BuildContext context) {
    popUntilToSpecifyPage(context, "/");
  }

  //pop
  static void pop<T extends Object?>(BuildContext context, [T? result]) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      Navigator.of(context).pop(result);
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }

  //pop
  static popBack(BuildContext? context, {Object? obj}) async {
    context = context ?? comNavigatorKey.currentContext!;
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      if (obj == null) {
        Navigator.pop(context);
      } else {
        Navigator.of(context).pop(obj);
      }
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }
}
