import 'dart:async';
import 'dart:isolate';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 14:17:36
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_interceptors.dart
/// Description: 京驿货车的日志拦截器
///
import 'package:jaguar_resty/interceptor/interceptors.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:jaguar_retrofit/jaguar_retrofit.dart';
import 'package:http/http.dart';
import 'package:jaguar_resty/jaguar_resty.dart';
import 'package:jpat_flutter_log_pkg/jpat_flutter_log_pkg.dart';

//日志拦截器
class DriverAppLogInterceptor extends Interceptor {
  static doWork(SendPort port1) {
    Logger.init(online: CommonChannel.developModeType == 2);
    ReceivePort rp2 = ReceivePort();
    SendPort port2 = rp2.sendPort;
    rp2.listen((messages) {
      // print("doWork message: $message");
      List<String> messs = messages as List<String>;
      logI(messs, needCallInfo: false);
      port1.send([1, "doWork 任务完成"]);
    });
    // 将新isolate中创建的SendPort发送到主isolate中用于通信
    port1.send([0, port2]);
  }

  @override
  FutureOr after(Response response) async {
    ReceivePort rp = ReceivePort();
    SendPort port1 = rp.sendPort;
    SendPort? port2;

    Isolate newIsolate = await Isolate.spawn<SendPort>(doWork, port1);
    rp.listen((message) {
      if (message[0] == 0) {
        port2 = message[1];
        List<String> messages = [];
        messages.add("响应 url:" + response.request!.url.path.toString());
        messages.add("响应 response code:" + response.statusCode.toString());
        messages.add("响应 response body:" + response.body);
        port2!.send(messages);
      } else {
        newIsolate.kill();
      }
    });
    return null;
  }

  FutureOr test(String response) async {
    ReceivePort rp = ReceivePort();
    SendPort port1 = rp.sendPort;
    SendPort? port2;

    Isolate newIsolate = await Isolate.spawn<SendPort>(doWork, port1);
    rp.listen((message) {
      if (message[0] == 0) {
        port2 = message[1];
        List<String> messages = [];
        messages.add("响应 url:" + response);

        port2!.send(messages);
      } else {
        newIsolate.kill();
      }
    });
    return null;
  }

  @override
  FutureOr<void> before(Method route) async {
    super.before(route);

    ReceivePort rp = new ReceivePort();
    SendPort port1 = rp.sendPort;
    SendPort? port2;

    Isolate newIsolate = await Isolate.spawn<SendPort>(doWork, port1);
    rp.listen((message) {
      if (message[0] == 0) {
        port2 = message[1];
        List<String> messages = [];
        messages.add("请求 head:" + route.getHeaders.toString());
        messages.add("请求 body Query:" + route.uri.getQuery.toString());
        messages.add("请求 url:" + route.uri.url.toString());
        messages.add("请求 metadataMap:" + route.getMetadata.toString());
        messages.add("请求 cookice:" + route.getCookies.toString());
        if (route is MethodWithBody) {
          messages.add("请求 body:" + route.getBody.toString());
        }
        port2!.send(messages);
      } else {
        newIsolate.kill();
      }
    });
    return null;
  }
}
