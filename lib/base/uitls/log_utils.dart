///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:09:43
/// FilePath: /jpat_flutter_framworks/lib/base/uitls/log_utils.dart
/// Description: 
///
import 'package:flutter/foundation.dart';

/// Prints a string representation of the object to the console.
void logV(message) {
  if (!kReleaseMode) {
    print("调试信息：$message");
  }
}

void logE(message) {
  if (!kReleaseMode) {
    print("调试信息：!!!!!!!!!!!!!!!!!!!!!! - >  $message");
  }
}

void logVs(List<Object> messages) {
  if (!kReleaseMode) {
    if (messages != null) {
      print("调试信息 ----------start：$messages");
      for (int i = 0; i < messages.length; i++) {
        print("调试信息：${messages[i]}");
      }
      print("调试信息 ----------end.");
    }
  }
}
