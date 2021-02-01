import 'package:flutter_logx/flutter_logx.dart';

///一个日志打印工具类
class LogUtils {
  LogUtils._();

  static void i(String msg, {String tag = "driverapp"}) {
    FlutterLogx.info("msg", tag: tag);
  }

  static void d(String msg, {String tag = "driverapp"}) {
    FlutterLogx.debug("msg", tag: tag);
  }

  static void v(String msg, {String tag = "driverapp"}) {
    FlutterLogx.verbose("msg", tag: tag);
  }

  static void w(String msg, {String tag = "driverapp"}) {
    FlutterLogx.warn("msg", tag: tag);
  }

  static void e(String msg, {String tag = "driverapp"}) {
    FlutterLogx.error("msg", tag: tag);
  }
}
