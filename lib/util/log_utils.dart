part of jd.mrd_flutter_frameworks;

///一个日志打印工具类
class LogUtils {
  LogUtils._();

  static void i(String msg, {String tag = "driverapp"}) {
    // FlutterlogX.info("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXInfo', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void d(String msg, {String tag = "driverapp"}) {
    // FlutterlogX.debug("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXDebug', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void v(String msg, {String tag = "driverapp"}) {
    // FlutterlogX.verbose("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXVerbose', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void w(String msg, {String tag = "driverapp"}) {
    // FlutterlogX.warn("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXWarn', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void e(String msg, {String tag = "driverapp"}) {
    // FlutterlogX.error("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXError', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }
}
