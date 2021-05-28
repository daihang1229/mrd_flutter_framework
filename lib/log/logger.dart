import 'package:flutter/material.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-28 16:02:28
/// FilePath: /mrd_flutter_framworks/lib/log/logger.dart
/// Description:
///
import 'package:jpat_flutter_log_pkg/jpat_flutter_log_pkg.dart';

import '../mrd_flutter_framworks.dart';

class Logger {
  static JpatLogger logger = JpatLogger.getLogger('driverapp');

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
void logI(
  message, {
  caller, //调用者（传入this，会打印runtimeType）
  bool keepList = false, //true:按照默认样式，false:换行打印
  bool needCallInfo = false, //是否更详细调用信息，会利用堆栈信息打出调用者和行号
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: true,
    d: false,
    e: false,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}
void logD(
  message, {
  caller, //调用者（传入this，会打印runtimeType）
  bool keepList = false, //true:按照默认样式，false:换行打印
  bool needCallInfo = false, //是否更详细调用信息，会利用堆栈信息打出调用者和行号
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: true,
    e: false,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}
void logV(
  message, {
  caller, //调用者（传入this，会打印runtimeType）
  bool keepList = false, //true:按照默认样式，false:换行打印
  bool needCallInfo = false, //是否更详细调用信息，会利用堆栈信息打出调用者和行号
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: false,
    w: false,
    v: true,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}
void logW(
  message, {
  caller, //调用者（传入this，会打印runtimeType）
  bool keepList = false, //true:按照默认样式，false:换行打印
  bool needCallInfo = false, //是否更详细调用信息，会利用堆栈信息打出调用者和行号
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: false,
    w: true,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}
void logE(
  message, {
  caller, //调用者（传入this，会打印runtimeType）
  bool keepList = false, //true:按照默认样式，false:换行打印
  bool needCallInfo = false, //是否更详细调用信息，会利用堆栈信息打出调用者和行号
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: true,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

class LogCallback implements JpatLogCallback {
  @override
  void logD(String message, String appTag, String moduleTag, {Map args}) {
     CommonChannel.COMMON_CHANNEL.invokeMethod('logXDebug', <String, String>{"tag": appTag, "msg": message});
  }

  @override
  void logE(String message, String appTag, String moduleTag, {Map args}) {
   CommonChannel.COMMON_CHANNEL.invokeMethod('logXError', <String, String>{"tag": appTag, "msg": message});
  }

  @override
  void logI(String message, String appTag, String moduleTag, {Map args}) {
   CommonChannel.COMMON_CHANNEL.invokeMethod('logXInfo', <String, String>{"tag": appTag, "msg": message});
  }

  @override
  void logV(String message, String appTag, String moduleTag, {Map args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod('logXVerbose', <String, String>{"tag": appTag, "msg": message});
  }

  @override
  void logW(String message, String appTag, String moduleTag, {Map args}) {
   CommonChannel.COMMON_CHANNEL.invokeMethod('logXWarn', <String, String>{"tag": appTag, "msg": message});
  }
}
