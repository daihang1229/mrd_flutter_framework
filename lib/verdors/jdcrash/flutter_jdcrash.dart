// import 'dart:async';
// import 'dart:isolate';

import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:jpat_flutter_mpass_crash/jpat_flutter_mpass_crash.dart';

class FlutterJDCrash {
  FlutterJDCrash._();

  // static const MethodChannel _channel = const MethodChannel('mrd_flutter_framworks');

  ///异常上报
  static void postCatchedException<T>(
    T callback(), {
    FlutterExceptionHandler? handler, //异常捕捉，用于自定义打印异常
    String? filterRegExp, //异常上报过滤正则，针对message
    bool debugUpload = false,
  }) {
    return JpatFlutterMpassCrash.postCatchedException(
      callback,
      isUpload: CommonChannel.developModeType == 2, // jdcrash上传，开发者这里可设置线上环境为true,其他环境为false,实现线上上报，其他不上班
      moduleName: "JpatFlutterMpassCrash", // 模块版名 默认是JpatMpass
      moduleVersion: "2.2.3", // 模块版本 默认是0.1.0
      exInfo: {"flutterSdkVersion": "2.2.3"}, //额外字段
    );
    // bool _isDebug = false;
    // assert(_isDebug = true); //只在debug模式下有效，debug模式下降_isDebug赋值成true啦
    // // This captures errors reported by the Flutter framework.
    // FlutterError.onError = (details) {
    //   Zone.current.handleUncaughtError(details.exception, details.stack!);
    // };
    // Isolate.current.addErrorListener(RawReceivePort((dynamic pair) {
    //   var isolateError = pair as List<dynamic>;
    //   var _error = isolateError.first;
    //   var _stackTrace = isolateError.last;
    //   Zone.current.handleUncaughtError(_error, _stackTrace);
    // }).sendPort);
    // // 在包含了 Dart 2.8 的 Flutter 1.17 中，使用 runZonedGuarded：
    // runZonedGuarded<Future<Null>>(() async {
    //   callback();
    // }, (error, stackTrace) {
    //   _filterAndUploadException(
    //     debugUpload,
    //     _isDebug,
    //     handler,
    //     filterRegExp,
    //     FlutterErrorDetails(exception: error, stack: stackTrace),
    //   );
    // });
  }

  // static void _filterAndUploadException(
  //   debugUpload,
  //   _isDebug,
  //   handler,
  //   filterRegExp,
  //   FlutterErrorDetails details,
  // ) {
  //   if (!_filterException(
  //         debugUpload,
  //         _isDebug,
  //         handler,
  //         filterRegExp,
  //         details,
  //       ) &&
  //       CommonChannel.developModeType == 2) {
  //     //只有线上环境才上报
  //     uploadException(message: details.exception.toString(), detail: details.stack.toString());
  //   }
  // }

  // static bool _filterException(bool debugUpload, bool _isDebug, FlutterExceptionHandler? handler, String? filterRegExp, FlutterErrorDetails details) {
  //   //默认debug下打印异常，不上传异常
  //   if (!debugUpload && _isDebug) {
  //     handler == null ? FlutterError.dumpErrorToConsole(details) : handler(details);
  //     return true;
  //   }
  //   //异常过滤
  //   if (filterRegExp != null) {
  //     RegExp reg = RegExp(filterRegExp);
  //     Iterable<Match> matches = reg.allMatches(details.exception.toString());
  //     if (matches.length > 0) {
  //       return true;
  //     }
  //   }
  //   return false;
  // }

  // ///上报自定义异常信息，data为文本附件
  // ///Android 错误分析=>跟踪数据=>extraMessage.txt
  // ///iOS 错误分析=>跟踪数据=>crash_attach.log
  // static Future<Null> uploadException({required String message, required String detail}) async {
  //   var map = {};
  //   map.putIfAbsent("crash_message", () => message);
  //   map.putIfAbsent("crash_detail", () => detail);

  //   await _channel.invokeMethod('postCatchedException', map); //jdflutter
  // }
}
