part of jd.mrd_flutter_frameworks;

/// NavigatorUtil - 页面导航管理工具类
///
/// 封装Flutter路由操作，提供统一的页面导航方法，简化页面跳转逻辑。
/// 包含页面入栈、出栈、替换、清空栈等操作，并增加了安全检查机制。
///
/// 核心功能：
/// - 页面入栈（普通跳转）
/// - 页面替换（关闭当前页面并打开新页面）
/// - 清空页面栈并打开新页面
/// - 返回到指定页面
/// - 返回到首页
/// - 普通返回（可携带结果）
///
/// 使用示例：
/// ```dart
/// // 普通页面跳转
/// NavigatorUtil.pushPage(context, DetailPage());
///
/// // 替换当前页面
/// NavigatorUtil.pushReplacement(context, NewPage());
///
/// // 清空页面栈并打开新页面
/// NavigatorUtil.pushAndRemoveUntil(context, HomePage());
///
/// // 返回上一页
/// NavigatorUtil.pop(context);
///
/// // 返回上一页并携带结果
/// NavigatorUtil.popBack(context, obj: result);
/// ```
///
/// 参考文章: https://juejin.im/post/5be2d6546fb9a049be5cf6d5
class NavigatorUtil {
  /// 导航记录Map，用于跟踪页面导航状态
  static Map<String, bool> navigatorMap = {};

  /// 将新页面入栈（普通页面跳转）
  ///
  /// 使用CupertinoPageRoute实现iOS风格的页面切换动画
  ///
  /// 参数:
  /// - context: BuildContext? 上下文对象，可为空（使用全局导航键）
  /// - page: Widget 需要跳转的目标页面
  /// - routeSettingName: String? 路由名称，用于后续导航定位
  /// - arguments: Object? 传递给目标页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future对象，可用于获取返回结果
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

  /// 将新页面入栈并关闭当前页面（替换当前页面）
  ///
  /// 关闭当前页面并打开新页面，节省内存并防止页面堆积
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - page: Widget 需要跳转的目标页面
  /// - routeSettingName: String? 路由名称，用于后续导航定位
  /// - arguments: Object? 传递给目标页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future对象，可用于获取返回结果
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

  /// 清空页面栈并打开新页面
  ///
  /// 移除所有已存在的页面，并打开指定的新页面作为根页面
  /// 常用于登录后跳转到主页、重置应用状态等场景
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - page: Widget 需要跳转的目标页面
  /// - routeSettingName: String? 路由名称，用于后续导航定位
  /// - arguments: Object? 传递给目标页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future对象，可用于获取返回结果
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

  /// 从深层次界面返回到指定的页面
  ///
  /// 通过路由名称定位并返回到指定页面，中间的所有页面都会被关闭
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - pageIdentifying: String 目标页面的路由名称标识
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

  /// 从深层次界面返回到主界面（根页面）
  ///
  /// 返回到应用的根页面（通常是首页），路由名称为"/"
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  static void popUntilToMain(BuildContext context) {
    popUntilToSpecifyPage(context, "/");
  }

  /// 返回上一页面（可携带结果）
  ///
  /// 关闭当前页面，可选择性地向上一页面返回结果数据
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - result: T? 返回给上一页面的结果数据
  static void pop<T extends Object?>(BuildContext context, [T? result]) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      Navigator.of(context).pop(result);
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }

  /// 返回上一页面的简化方法（可携带结果）
  ///
  /// pop方法的简化版本，支持空上下文（使用全局导航键）
  ///
  /// 参数:
  /// - context: BuildContext? 上下文对象，可为空（使用全局导航键）
  /// - obj: Object? 返回给上一页面的结果数据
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
