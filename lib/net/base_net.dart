import 'dart:async';
import 'dart:io';

import 'package:flutter_network/flutter_network.dart';
import 'package:jaguar_serializer/jaguar_serializer.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';

class BaseNet {
  String? lopDn;

  String? url;

  BaseNet.transmit() {
    lopDn = 'transmit.mrd.jd.com';
  }

  BaseNet.vehicle() {
    lopDn = 'vehicle.mrd.com';
  }

  BaseNet.airline() {
    lopDn = 'airline.mrd.jd.com';
  }

  BaseNet.railway() {
    lopDn = 'railway.mrd.jd.com';
  }

  void method(String url) {
    this.url = url;
  }

  Future<T> request<T>(Map<dynamic, Serializer?>? params, Serializer<T>? respFormat) {
    Completer<T> completer = Completer();

    WLWgHttpBuilder builder = WLWgHttpBuilder(success: (resp) {
      try {
        BaseResp? baseResp = resp as BaseResp?;
        Object? data = baseResp?.data;
        if (data != null) {
          if (respFormat == null) {
            completer.complete(data as T);
            return;
          }
          T t = respFormat.fromMap(data as Map) as T;
          completer.complete(t);
        } else {
          completer.completeError(ResponseError(-4, '内容为空'));
        }
      } catch (e) {
        completer.completeError(ResponseError(-3, '解析失败'));
      }
    }, failure: (resp) {
      completer.completeError(ResponseError(resp?.getResponseCode() ?? -1, resp?.getResponseMessage() ?? ''));
    }, error: (resp, msg) {
      completer.completeError(ResponseError(-2, msg, ext: resp?.reasonPhrase));
    });

    builder
        .setAppId(BaseConfigArgs.APP_ID.toString())
        .setCookie('ws_key=${CommonChannel.a2}')
        .setClient(Platform.isAndroid ? 'android' : 'ios')
        .setTicketType('app')
        .setNetworkType(CommonChannel.developModeType!)
        .setShowLog(BaseConfigArgs.isTest())
        .setSuccessCode(1)
        .setIsPostJson(true)
        .setWLResponseJson(BaseRespSerializer());

    params?.forEach((key, value) {
      if(value == null){
        builder.addParams(key);
      }else{
        builder.addParams(key,ser: value);
      }
    });

    builder.create().sendToWgHttp();


    return completer.future;
  }
}
