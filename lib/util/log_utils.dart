part of jd.mrd_flutter_frameworks;

///一个日志打印工具类
class LogUtils {
  LogUtils._();

  static void i(String msg, {String tag = "driverapp"}) {
    // FlutterLogx.info("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logxInfo', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void d(String msg, {String tag = "driverapp"}) {
    // FlutterLogx.debug("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logxDebug', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void v(String msg, {String tag = "driverapp"}) {
    // FlutterLogx.verbose("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logxVerbose', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void w(String msg, {String tag = "driverapp"}) {
    // FlutterLogx.warn("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logxWarn', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  static void e(String msg, {String tag = "driverapp"}) {
    // FlutterLogx.error("msg", tag: tag);
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logxError', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }
}
