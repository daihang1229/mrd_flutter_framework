import 'dart:convert';
import 'dart:isolate';
import 'package:flutter_network/src/base/BaseInterceptor.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:dio/dio.dart';
//日志拦截器
class DriverAppLogInterceptor extends BaseInterceptor {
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

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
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
          String cookie = options.headers['Cookie'] ?? options.headers['cookie'];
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
