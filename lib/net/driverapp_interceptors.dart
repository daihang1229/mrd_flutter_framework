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
    
    messages.add("请求 url:" + response.request.url.toString());
    messages.add("response code:" + response.statusCode.toString());
    messages.add("response body:" + response.body);
    logDs(messages);
    return null;
  }

  @override
  FutureOr<void> before(RouteBase route) {
    super.before(route);
    List<String> messages = [];
    messages.add("head:" + route.getHeaders.toString());
    messages.add("body Query:" + route.getQuery.toString());
    messages.add("url:" + route.getUrl.toString());
    messages.add("metadataMap:" + route.metadataMap.toString());
    messages.add("cookice:" + route.getCookies.toString());
    if (route is Post) {
      Post p = route;
      messages.add("body:" + p.getBody().toString());
    }
    logDs(messages);
    return null;
  }
}
