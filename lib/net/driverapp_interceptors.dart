import 'dart:async';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 14:17:36
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_interceptors.dart
/// Description: 京驿货车的日志拦截器
///

import 'package:jaguar_resty/interceptor/interceptors.dart';
import 'package:jaguar_resty/response/response.dart';
import 'package:jaguar_resty/routes/routes.dart';
import 'package:mrd_flutter_framworks/base/uitls/log_utils.dart';

//日志拦截器
class DriverAppLogInterceptor extends Interceptor {
  @override
  FutureOr after(StringResponse response) {
    List<String> messages = [];
    messages.add("响应 url:" + response.request.url.toString());
    messages.add("响应 response code:" + response.statusCode.toString());
    messages.add("响应 response body:" + response.body);
    logDs(messages,needcallInfo: false);
    return null;
  }

  @override
  FutureOr<void> before(RouteBase route) {
    super.before(route);
    List<String> messages = [];
    messages.add("请求 head:" + route.getHeaders.toString());
    messages.add("请求 body Query:" + route.getQuery.toString());
    messages.add("请求 url:" + route.getUrl.toString());
    messages.add("请求 metadataMap:" + route.metadataMap.toString());
    messages.add("请求 cookice:" + route.getCookies.toString());
    if (route is Post) {
      Post p = route;
      messages.add("请求 body:" + p.getBody().toString());
    }
    logDs(messages,needcallInfo: false);
    return null;
  }
}
