///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:09:43
/// FilePath: /mrd_flutter_framworks/lib/base/uitls/log_utils.dart
/// Description:
///
import 'package:flutter/foundation.dart';
import 'package:mrd_flutter_framworks/base/uitls/custom_trace.dart';

import '../../mrd_flutter_framworks.dart';

/// Prints a string representation of the object to the console.
void logI(message) {
  CustomTrace programInfo = CustomTrace(StackTrace.current);
  JPatLogUtils.i("===========京驿货车Info日志开始=================");
  JPatLogUtils.i("调用者：${programInfo.callerFunctionName}");
  JPatLogUtils.i("行号：${programInfo.lineNumber}");
  JPatLogUtils.i("调试信息：$message");
  JPatLogUtils.i("===========京驿货车Info日志结束=================");
}

void logD(message) {
  CustomTrace programInfo = CustomTrace(StackTrace.current);
  JPatLogUtils.d("===========京驿货车Debug日志开始=================");
  JPatLogUtils.d("调用者：${programInfo.callerFunctionName}");
  JPatLogUtils.d("行号：${programInfo.lineNumber}");
  JPatLogUtils.d("调试信息：$message");
  JPatLogUtils.d("===========京驿货车Debug日志结束=================");
}

void logV(message) {
  CustomTrace programInfo = CustomTrace(StackTrace.current);
  JPatLogUtils.v("===========京驿货车Verbose日志开始=================");
  JPatLogUtils.v("调用者：${programInfo.callerFunctionName}");
  JPatLogUtils.v("行号：${programInfo.lineNumber}");
  JPatLogUtils.v("调试信息：$message");
  JPatLogUtils.v("===========京驿货车Verbose日志结束=================");
}

void logW(message) {
  CustomTrace programInfo = CustomTrace(StackTrace.current);
  JPatLogUtils.w("===========京驿货车Warn日志开始=================");
  JPatLogUtils.w("调用者：${programInfo.callerFunctionName}");
  JPatLogUtils.w("行号：${programInfo.lineNumber}");
  JPatLogUtils.w("调试信息：$message");
  JPatLogUtils.w("===========京驿货车Warn日志结束=================");
}

void logE(message) {
  CustomTrace programInfo = CustomTrace(StackTrace.current);
  JPatLogUtils.e("===========京驿货车Error日志开始=================");
  JPatLogUtils.e("调用者：${programInfo.callerFunctionName}");
  JPatLogUtils.e("行号：${programInfo.lineNumber}");
  JPatLogUtils.e("调试信息：$message");
  JPatLogUtils.e("===========京驿货车Error日志结束=================");
}

void logDs(List<Object> messages) {
  if (messages != null) {
    CustomTrace programInfo = CustomTrace(StackTrace.current);
    JPatLogUtils.d("===========京驿货车Debug数组日志开始=================");
    JPatLogUtils.d("调用者：${programInfo.callerFunctionName}");
    JPatLogUtils.d("行号：${programInfo.lineNumber}");
    JPatLogUtils.d("调试信息：----------begin----");
    for (int i = 0; i < messages.length; i++) {
      JPatLogUtils.d("${messages[i]}");
    }
    JPatLogUtils.d("调试信息 ----------end----");
  }
  JPatLogUtils.d("===========京驿货车Debug数组日志结束=================");
}
