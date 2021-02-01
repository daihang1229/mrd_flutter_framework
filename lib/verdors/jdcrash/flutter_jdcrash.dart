///
/// Author: liyanjun43@jd.com
/// Date: 2020-10-30 18:11:05
/// FilePath: /mrd_flutter_framworks/lib/verdors/jdcrash/flutter_jdcrash.dart
/// Description: jdcrash
/// 参考：https://flutter.cn/docs/cookbook/maintenance/error-reporting
/// 参考：flutter bugly
///
import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

class FlutterJDCrash {
  FlutterJDCrash._();

  static const MethodChannel _channel = const MethodChannel('mrd_flutter_framworks');
  static const MethodChannel _buglyChannel = const MethodChannel('crazecoder/flutter_bugly');

  ///异常上报
  static void postCatchedException<T>(
    T callback(), {
    FlutterExceptionHandler handler, //异常捕捉，用于自定义打印异常
    String filterRegExp, //异常上报过滤正则，针对message
    bool debugUpload = false,
  }) {
    bool _isDebug = false;
    assert(_isDebug = true); //只在debug模式下有效，debug模式下降_isDebug赋值成true啦
    // This captures errors reported by the Flutter framework.
    FlutterError.onError = (details) {
      Zone.current.handleUncaughtError(details.exception, details.stack);
    };
    Isolate.current.addErrorListener(RawReceivePort((dynamic pair) {
      var isolateError = pair as List<dynamic>;
      var _error = isolateError.first;
      var _stackTrace = isolateError.last;
      Zone.current.handleUncaughtError(_error, _stackTrace);
    }).sendPort);
    // 在包含了 Dart 2.8 的 Flutter 1.17 中，使用 runZonedGuarded：
    runZonedGuarded<Future<Null>>(() async {
      callback();
    }, (error, stackTrace) {
      // FlutterLogx.error('接收异常位置==0');
      _filterAndUploadException(
        debugUpload,
        _isDebug,
        handler,
        filterRegExp,
        FlutterErrorDetails(exception: error, stack: stackTrace),
      );
    });
  }

  static void _filterAndUploadException(
    debugUpload,
    _isDebug,
    handler,
    filterRegExp,
    FlutterErrorDetails details,
  ) {
    if (!_filterException(
          debugUpload,
          _isDebug,
          handler,
          filterRegExp,
          details,
        ) &&
        CommonChannel.developModeType == 2) {
      //只有线上环境才上报
      uploadException(message: details.exception.toString(), detail: details.stack.toString());
    }
  }

  static bool _filterException(bool debugUpload, bool _isDebug, FlutterExceptionHandler handler, String filterRegExp, FlutterErrorDetails details) {
    // FlutterLogx.error('接收异常位置==1===是否是debug===${_isDebug}');
    //默认debug下打印异常，不上传异常
    if (!debugUpload && _isDebug) {
      handler == null ? FlutterError.dumpErrorToConsole(details) : handler(details);
      return true;
    }
    // FlutterLogx.error('接收异常位置==2');
    //异常过滤
    if (filterRegExp != null) {
      RegExp reg = RegExp(filterRegExp);
      Iterable<Match> matches = reg.allMatches(details.exception.toString());
      if (matches.length > 0) {
        return true;
      }
    }
    // FlutterLogx.error('接收异常位置==3');
    return false;
  }

  ///上报自定义异常信息，data为文本附件
  ///Android 错误分析=>跟踪数据=>extraMessage.txt
  ///iOS 错误分析=>跟踪数据=>crash_attach.log
  static Future<Null> uploadException({@required String message, @required String detail}) async {
    var map = {};
    // FlutterLogx.error('接收异常位置==jdcrash===$message,===stackTrace==$detail');
    map.putIfAbsent("crash_message", () => message);
    map.putIfAbsent("crash_detail", () => detail);
  //   FlutterLogx.error('_channel==$_channel=====实际====${MethodChannel('mrd_flutter_framworks')}');
  //  FlutterLogx.error('_buglyChannel==$_buglyChannel====实际===${MethodChannel('crazecoder/flutter_bugly')}');

    await _channel.invokeMethod('postCatchedException', map); //jdflutter
    await _buglyChannel.invokeMethod('postCatchedException', map); //bugly
  }
}
