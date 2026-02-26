///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/verdors/jdcrash/flutter_jdcrash.dart
/// Description: Flutter崩溃捕获和上报工具，用于捕获应用异常并上报到服务器
///
import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/verdors/engine/route/flutter_route_recorder_engine.dart';

/// FlutterJDCrash - Flutter崩溃捕获和上报工具
///
/// 提供Flutter应用异常捕获和上报功能，支持捕获框架异常、Isolate异常和Zone异常
/// 可以过滤特定异常，并支持自定义异常处理
///
/// 核心功能:
/// - 异常捕获和处理
/// - 异常过滤
/// - 异常上报到服务器
///
/// 使用场景:
/// - 应用崩溃监控
/// - 异常数据收集
/// - 线上问题排查
class FlutterJDCrash {
  /// 私有构造函数，防止实例化
  FlutterJDCrash._();

  /// 与原生平台通信的方法通道
  static const MethodChannel _channel = MethodChannel('mrd_flutter_framworks');

  /// 异常捕获和上报
  ///
  /// 捕获应用中的异常并根据配置进行处理和上报
  /// 捕获并处理应用中的异常
  ///
  /// 设置全局异常捕获机制，包括Flutter框架异常、Isolate异常和Zone异常
  /// 可以通过参数配置异常处理方式和上报策略
  ///
  /// 参数:
  /// - callback: T Function() 需要执行的回调函数，通常是应用的入口函数
  /// - handler: FlutterExceptionHandler? 自定义异常处理函数，用于打印或处理异常
  /// - filterRegExp: String? 异常过滤正则表达式，匹配异常消息，匹配成功的异常不会上报
  /// - debugUpload: bool 是否在调试模式下也上报异常，默认为false
  ///
  /// 使用示例:
  /// ```dart
  /// FlutterJDCrash.postCatchedException(
  ///   () => runApp(MyApp()),
  ///   filterRegExp: 'NetworkError|SocketException',
  /// );
  /// ```
  static void postCatchedException<T>(
    T Function() callback, {
    FlutterExceptionHandler? handler,
    String? filterRegExp,
    bool debugUpload = true,
  }) {
    bool isDebug = false;
    assert(isDebug = true); //只在debug模式下有效，debug模式下降_isDebug赋值成true啦
    // This captures errors reported by the Flutter framework.
    FlutterError.onError = (details) {
      Zone.current.handleUncaughtError(
        details.exception,
        details.stack ?? StackTrace.empty,
      );
    };
    Isolate.current.addErrorListener(RawReceivePort((dynamic pair) {
      var isolateError = pair as List<dynamic>;
      var error = isolateError.first;
      var stackTrace = isolateError.last;
      Zone.current.handleUncaughtError(error, stackTrace);
    }).sendPort);
    // 在包含了 Dart 2.8 的 Flutter 1.17 中，使用 runZonedGuarded：
    runZonedGuarded<Future<void>>(() async {
      callback();
    }, (error, stackTrace) {
      String flutterRouteRecordStr = FlutterRouteRecorderEngine.instance.getRouteHistoryString();
      _filterAndUploadException(
        true,
        isDebug,
        handler,
        filterRegExp,
        flutterRouteRecordStr,
        FlutterErrorDetails(exception: error, stack: stackTrace),
      );
    });
  }

  /// 过滤并上传异常
  ///
  /// 根据配置过滤异常，并决定是否上传到服务器
  /// 只有在线上环境（developModeType == 2）才会上报异常
  ///
  /// 参数:
  /// - debugUpload: bool 是否在调试模式下上报异常
  /// - isDebug: bool 是否为调试模式
  /// - handler: FlutterExceptionHandler? 自定义异常处理函数
  /// - filterRegExp: String? 异常过滤正则表达式
  /// - details: FlutterErrorDetails 异常详情
  static void _filterAndUploadException(
    debugUpload,
    isDebug,
    handler,
    filterRegExp,
    flutterRouteRecordStr,
    FlutterErrorDetails details,
  ) {
    if (!_filterException(
      debugUpload,
      isDebug,
      handler,
      filterRegExp,
      details,
    )) {
      //只有线上环境才上报
      uploadException(
        message: details.exception.toString(),
        detail: details.stack.toString(),
        flutterRouteRecordStr: flutterRouteRecordStr,
      );
    }
  }

  /// 过滤异常
  ///
  /// 根据配置决定是否过滤掉特定异常，不进行上报
  /// 过滤规则包括：调试模式下不上报、正则表达式匹配过滤
  ///
  /// 参数:
  /// - debugUpload: bool 是否在调试模式下上报异常
  /// - isDebug: bool 是否为调试模式
  /// - handler: FlutterExceptionHandler? 自定义异常处理函数
  /// - filterRegExp: String? 异常过滤正则表达式
  /// - details: FlutterErrorDetails 异常详情
  ///
  /// 返回值:
  /// - bool 是否过滤掉此异常（true表示过滤，不上报）
  static bool _filterException(bool debugUpload, bool isDebug, FlutterExceptionHandler? handler, String? filterRegExp, FlutterErrorDetails details) {
    //默认debug下打印异常，不上传异常
    if (!debugUpload && isDebug) {
      handler == null ? FlutterError.dumpErrorToConsole(details) : handler(details);
      return true;
    }
    //异常过滤
    if (filterRegExp != null) {
      RegExp reg = RegExp(filterRegExp);
      Iterable<Match> matches = reg.allMatches(details.exception.toString());
      if (matches.isNotEmpty) {
        return true;
      }
    }
    return false;
  }

  /// 上报自定义异常信息
  ///
  /// 将异常信息上报到服务器，用于后续分析和处理
  /// 异常信息会作为文本附件保存：
  /// - Android: 错误分析=>跟踪数据=>extraMessage.txt
  /// - iOS: 错误分析=>跟踪数据=>crash_attach.log
  ///
  /// 参数:
  /// - message: String 异常消息，通常是异常的toString()结果
  /// - detail: String 异常详情，通常是堆栈跟踪信息
  ///
  /// 返回值:
  /// - Future<Null> 异步操作完成的Future
  ///
  /// 使用示例:
  /// ```dart
  /// try {
  ///   // 可能抛出异常的代码
  /// } catch (e, stack) {
  ///   FlutterJDCrash.uploadException(
  ///     message: e.toString(),
  ///     detail: stack.toString(),
  ///   );
  /// }
  /// ```
  static Future<Null> uploadException({required String message, required String detail, required String flutterRouteRecordStr}) async {
    var map = {};
    // 异常信息
    map.putIfAbsent("crash_message", () => message);
    // 异常堆栈信息
    map.putIfAbsent("crash_detail", () => detail);
    // 自定义 扩展字段
    Map<String, String> exInfo = {};
    exInfo.putIfAbsent("flutter_route_records", () => flutterRouteRecordStr);
    map.putIfAbsent("exInfo", () => exInfo);
    // 上报异常信息
    await _channel.invokeMethod('postCatchedException', map); //jdflutter
  }
}
