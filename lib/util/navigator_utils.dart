///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/navigator_utils.dart
/// Description: 导航工具类，提供页面导航和路由管理功能
///
part of '../mrd_flutter_framworks.dart';

/// NavigatorUtil - 导航工具类
///
/// 提供页面导航和路由管理功能，封装了Flutter的Navigator API
/// 增加了安全检查和异常处理，避免常见的导航错误
///
/// 核心功能:
/// - 页面跳转（push）
/// - 页面替换（pushReplacement）
/// - 清空路由栈并打开新页面（pushAndRemoveUntil）
/// - 返回到指定页面（popUntilToSpecifyPage）
/// - 返回到主页面（popUntilToMain）
/// - 页面返回（pop）
///
/// 使用场景:
/// - 页面间导航
/// - 登录流程
/// - 多级页面返回
/// - 页面结果返回
class NavigatorUtil {
  /// 导航记录Map
  ///
  /// 用于跟踪页面导航状态
  static Map<String, bool> navigatorMap = {};

  /// 打开新页面
  ///
  /// 将新页面推入导航栈
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext? 上下文，如果为null则使用全局导航器上下文
  /// - page: Widget 要打开的页面组件
  /// - routeSettingName: String? 路由名称，用于后续导航识别
  /// - arguments: Object? 传递给新页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.pushPage(context, DetailPage());
  /// ```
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

  /// 打开新页面并替换当前页面
  ///
  /// 将新页面推入导航栈，并移除当前页面
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - page: Widget 要打开的页面组件
  /// - routeSettingName: String? 路由名称，用于后续导航识别
  /// - arguments: Object? 传递给新页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.pushReplacement(context, HomePage());
  /// ```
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

  /// 清空路由栈并打开新页面
  ///
  /// 移除导航栈中的所有页面，并推入新页面
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - page: Widget 要打开的页面组件
  /// - routeSettingName: String? 路由名称，用于后续导航识别
  /// - arguments: Object? 传递给新页面的参数
  ///
  /// 返回值:
  /// - Future 页面返回时的Future
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.pushAndRemoveUntil(context, LoginPage());
  /// ```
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

  /// 返回到指定页面
  ///
  /// 从当前页面返回到导航栈中指定名称的页面
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - pageIdentifying: String 目标页面的路由名称
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.popUntilToSpecifyPage(context, '/home');
  /// ```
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

  /// 返回到主页面
  ///
  /// 从当前页面返回到应用的主页面（路由名为"/"的页面）
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.popUntilToMain(context);
  /// ```
  static void popUntilToMain(BuildContext context) {
    popUntilToSpecifyPage(context, "/");
  }

  /// 返回上一页面
  ///
  /// 从当前页面返回到上一页面
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - result: T? 返回给上一页面的结果数据
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.pop(context);
  /// NavigatorUtil.pop(context, 'result data');
  /// ```
  /// pop 增强：如果可以pop则pop，不能则调用CommonChannel.onBackPress()返回原生
  static void pop<T extends Object?>(BuildContext context, [T? result]) {
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      final nav = Navigator.of(context);
      if (nav.canPop()) {
        nav.pop(result);
      } else {
        // 注意：CommonChannel.onBackPress() 请确保主库已正确import对应实现
        CommonChannel.onBackPress();
      }
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }

  /// 返回上一页面（别名方法）
  ///
  /// 从当前页面返回到上一页面，功能与pop相同
  /// 包含安全检查，避免在组件已释放时调用导致异常
  ///
  /// 参数:
  /// - context: BuildContext? 上下文，如果为null则使用全局导航器上下文
  /// - obj: Object? 返回给上一页面的结果数据
  ///
  /// 使用示例:
  /// ```dart
  /// NavigatorUtil.popBack(context);
  /// NavigatorUtil.popBack(context, {'result': 'success'});
  /// ```
  /// popBack 增强：如果可以pop则pop，否则调用CommonChannel.onBackPress()返回原生
  static popBack(BuildContext? context, {Object? obj}) async {
    context = context ?? comNavigatorKey.currentContext!;
    try {
      State? state = context.findAncestorStateOfType();
      if (!(state?.mounted ?? false)) return;
      final nav = Navigator.of(context);
      if (nav.canPop()) {
        if (obj == null) {
          nav.pop();
        } else {
          nav.pop(obj);
        }
      } else {
        // 注意：CommonChannel.onBackPress() 请确保主库已正确import对应实现
        CommonChannel.onBackPress();
      }
    } catch (e) {
      //如果已经释放  会产生异常Looking up a deactivated widget's ancestor is unsafe.
    }
  }
}
