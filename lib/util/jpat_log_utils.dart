///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/jpat_log_utils.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;

///一个日志打印工具类
class JPatLogUtils {
  JPatLogUtils._();

  static void i(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXInfo', <String, String>{"tag": tag, "msg": msg});
    } else {
      // if (!kReleaseMode) {
        print(msg);
      // }
    }
  }

  static void d(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXDebug', <String, String>{"tag": tag, "msg": msg});
    } else {
    //  if (!kReleaseMode) {
        print(msg);
      // }
    }
  }

  static void v(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXVerbose', <String, String>{"tag": tag, "msg": msg});
    } else {
      // if (!kReleaseMode) {
        print(msg);
      // }
    }
  }

  static void w(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXWarn', <String, String>{"tag": tag, "msg": msg});
    } else {
      // if (!kReleaseMode) {
        print(msg);
      // }
    }
  }

  static void e(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXError', <String, String>{"tag": tag, "msg": msg});
    } else {
      // if (!kReleaseMode) {
        print(msg);
      // }
    }
  }

  static void uploadTodayLog() {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('logXUploadTodayLog');
    }
  }

  static void uploadLogManually(String date) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod('uploadLogManually', <String, String>{"date": date});
    }
  }
}
