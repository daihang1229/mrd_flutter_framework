///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_interceptors.dart
/// Description: 网络请求拦截器实现
///
/// 提供网络请求的日志拦截器，用于记录请求和响应的详细信息
/// 使用Isolate进行日志处理，避免阻塞主线程
/// 支持请求和响应的详细日志记录
///
import 'dart:convert';
import 'dart:isolate';

import 'package:dio/dio.dart';
import 'package:flutter_network/src/base/BaseInterceptor.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// DriverAppLogInterceptor - 日志拦截器
///
/// 继承自BaseInterceptor，提供网络请求和响应的日志记录功能
/// 使用Isolate进行日志处理，避免阻塞主线程
///
/// 核心功能:
/// - 记录请求和响应的详细信息
/// - 使用Isolate进行日志处理
/// - 支持线上和开发环境的日志配置
///
/// 使用场景:
/// - 网络请求的调试和监控
/// - 问题排查和性能分析
class DriverAppLogInterceptor extends BaseInterceptor {
  /// Isolate工作函数
  ///
  /// 在独立的Isolate中处理日志记录，避免阻塞主线程
  /// 接收消息并记录日志，完成后发送完成信号
  ///
  /// 参数:
  /// - port1: SendPort 主Isolate的发送端口
  static doWork(SendPort port1) {
    ReceivePort rp2 = ReceivePort();
    SendPort port2 = rp2.sendPort;
    rp2.listen((messages) {
      Map<String, dynamic> messageSend = messages as Map<String, dynamic>;
      List<String> messs = messageSend['data'] as List<String>;
      logI(messs, needCallInfo: false);
      port1.send([1, "doWork 任务完成"]);
    });
    // 将新isolate中创建的SendPort发送到主isolate中用于通信
    port1.send([0, port2]);
  }

  /// 响应拦截处理
  ///
  /// 拦截网络请求的响应，记录响应的详细信息
  /// 使用Isolate进行日志处理，避免阻塞主线程
  ///
  /// 参数:
  /// - response: Response 响应对象
  /// - handler: ResponseInterceptorHandler 响应处理器
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    super.onResponse(response, handler);
    try {
      ReceivePort rp = ReceivePort();
      SendPort port1 = rp.sendPort;
      SendPort? port2;
      Isolate newIsolate = await Isolate.spawn<SendPort>(doWork, port1);
      rp.listen((message) {
        if (message[0] == 0) {
          port2 = message[1];

          List<String> messages = [];
          messages.add("响应 url:${response.realUri}");
          messages.add("响应 response code:${response.statusCode}");
          messages.add("响应 response body:${jsonEncode(response.data)}");
          Map<String, dynamic> messageSend = {
            'online': CommonChannel.developModeType == 2,
            'data': messages,
          };
          port2!.send(messageSend);
        } else {
          newIsolate.kill();
        }
      });
    } catch (e) {
      print("拦截器响应发生错误：$e");
    }
  }

  /// 请求拦截处理
  ///
  /// 拦截网络请求，记录请求的详细信息
  /// 使用Isolate进行日志处理，避免阻塞主线程
  ///
  /// 参数:
  /// - options: RequestOptions 请求选项
  /// - handler: RequestInterceptorHandler 请求处理器
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    super.onRequest(options, handler);
    try {
      ReceivePort rp = ReceivePort();
      SendPort port1 = rp.sendPort;
      SendPort? port2;

      Isolate newIsolate = await Isolate.spawn<SendPort>(doWork, port1);
      rp.listen((message) {
        if (message[0] == 0) {
          port2 = message[1];
          List<String> messages = [];
          messages.add("请求 head:${jsonEncode(options.headers)}");
          messages.add("请求 body Query:${jsonEncode(options.queryParameters)}");
          messages.add("请求 url:${options.baseUrl} path；${options.path}");
          String cookie =
              options.headers['Cookie'] ?? options.headers['cookie'];
          messages.add("请求 Cookie：$cookie");
          if (options.method.toUpperCase() == 'POST') {
            messages.add("请求 body：${options.data}");
          }
          Map<String, dynamic> messageSend = {
            'online': CommonChannel.developModeType == 2,
            'data': messages,
          };
          port2!.send(messageSend);
        } else {
          newIsolate.kill();
        }
      });
    } catch (e) {
      print("拦截器请求发生错误：$e");
    }
  }
}
