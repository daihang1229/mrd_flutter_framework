import 'dart:async';
import 'dart:io';

import 'package:encrypt/encrypt.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:jaguar_serializer/jaguar_serializer.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';
import 'package:pointycastle/asymmetric/api.dart';

enum LopDnType {
  vehicle,//# 承运商管理
  transmit,//运输
  airline,//航空
  railway,//铁路
}

class BaseNet<T> {
  String? _lopDn;

  String? _url;

  final Map<dynamic, Serializer?> _params = {};

  Serializer<T>? _respFormat;

  late String _aeskey;
  late String _aesiv;

  ///请求加密-1 报文加密-2 都加密-3
  int _secretStatus = 0;

  BaseNet.transmit() {
    _lopDn = 'transmit.mrd.jd.com';
  }

  BaseNet.vehicle() {
    _lopDn = 'vehicle.mrd.com';
  }

  BaseNet.airline() {
    _lopDn = 'airline.mrd.jd.com';
  }

  BaseNet.railway() {
    _lopDn = 'railway.mrd.jd.com';
  }

  BaseNet<T> method(String url) {
    this._url = url;
    return this;
  }

  BaseNet<T> requestSecret() {
    _secretStatus++;
    return this;
  }

  BaseNet<T> responseSecret() {
    _secretStatus += 2;
    return this;
  }

  BaseNet<T> allSecret() {
    _secretStatus = 3;
    return this;
  }

  BaseNet<T> addParam(dynamic param, [Serializer? ser]) {
    _params[param] = ser;
    return this;
  }

  BaseNet<T> responseFormat(Serializer<T>? respFormat) {
    _respFormat = respFormat;
    return this;
  }

  Future<List<T>> requestList() {
    Completer<List<T>> completer = Completer();
    WLWgHttpBuilder builder = WLWgHttpBuilder(success: (resp) {
      try {
        BaseResp? baseResp = resp as BaseResp?;
        Object? data = baseResp?.data;
        if (data != null) {
          if (_respFormat == null) {
            completer.complete(data as List<T>);
            return;
          }

          List list = data as List;

          List<T> result = [];

          for (var element in list) {
            T t = _respFormat?.fromMap(element as Map) as T;
            result.add(t);
          }

          completer.complete(result);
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
        .setClientVersion(CommonChannel.clientVersion ?? '')
        .setIsPostJson(true)
        .setWLResponseJson(BaseRespSerializer())
        .setPath(_url.safe())
        .setLopDn(_lopDn.safe());

    if (_secretStatus > 0) {
      builder.setPkId(_getPkid).setPublicKey(_getPublicKey);
      if (_secretStatus != 2) {
        builder.setRequestEncryption(true);
      }
      if (_secretStatus >= 2) {
        builder.setResponseEncryption(true).setHead(_getWlencryptedHeader());
      }
    }

    _params.forEach((key, value) {
      if (value == null) {
        builder.addParams(key);
      } else {
        builder.addParams(key, ser: value);
      }
    });

    builder.create().sendToWgHttp();

    return completer.future;
  }

  Future<T> request() {
    Completer<T> completer = Completer();

    WLWgHttpBuilder builder = WLWgHttpBuilder(success: (resp) {
      try {
        BaseResp? baseResp = resp as BaseResp?;
        Object? data = baseResp?.data;
        if (data != null) {
          if (_respFormat == null) {
            completer.complete(data as T);
            return;
          }
          T t = _respFormat?.fromMap(data as Map) as T;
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
        .setClientVersion(CommonChannel.clientVersion ?? '')
        .setIsPostJson(true)
        .setWLResponseJson(BaseRespSerializer())
        .setPath(_url.safe())
        .setLopDn(_lopDn.safe());

    if (_secretStatus > 0) {
      builder.setPkId(_getPkid).setPublicKey(_getPublicKey);
      if (_secretStatus != 2) {
        builder.setRequestEncryption(true);
      }
      if (_secretStatus >= 2) {
        builder.setResponseEncryption(true).setHead(_getWlencryptedHeader());
      }
    }

    _params.forEach((key, value) {
      if (value == null) {
        builder.addParams(key);
      } else {
        builder.addParams(key, ser: value);
      }
    });

    builder.create().sendToWgHttp();

    return completer.future;
  }

  String get _getPkid {
    switch (CommonChannel.developModeType) {
      case 0:
        return '167';
      case 1:
        return '13';
      case 2:
        return '16';
      default:
    }
    return '';
  }

  //获取lopDn 服务域
  static String modeLopDn(LopDnType type) {
    Map map = {
      LopDnType.vehicle: {0: 'vehicle.mrd.com', 1: 'vehicle.mrd.com'},
      LopDnType.transmit: {0: 'transmit.mrd.jd.com', 1: 'returntest.transmit.mrd.jd.com'},
      LopDnType.airline: {0: 'airline.mrd.jd.com', 1: 'airline.mrd.jd.com'},
      LopDnType.railway: {0: 'railway.mrd.jd.com', 1: 'railway.mrd.jd.com'},
    };
    if(map[type] == null){
      throw Exception('请正确指定服务域LopDnType字段');
    }
    return map[type]![CommonChannel.returnTest];
  }
  ///
  /// description: 获取加密的heade
  ///
  Map<String, String> _getWlencryptedHeader() {
    String pubkey = _getPublicKey;
    String kpiid = _getPkid;
    _aeskey = JDBase64Util.randomBit(16);
    _aesiv = JDBase64Util.randomBit(16);
    String keyIV = _aeskey + _aesiv;

    //  RSAPublicKey
    RSAPublicKey publicKey = RSAKeyParser().parse(pubkey) as RSAPublicKey;
    final encrypter = Encrypter(RSA(publicKey: publicKey));
    final encrypted = encrypter.encrypt(keyIV);
    return {'ciphertext': encrypted.base64, 'pkid': kpiid};
  }

  ///
  /// description: 获取公钥
  ///
  String get _getPublicKey {
    switch (CommonChannel.developModeType) {
      case 0:
        String pubkey = '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCaOZM+OAcz1WaP2D23+waUXz00xHgU5iJJf/cx0JKyXeUMHxqqZblldrpQFC14zzyAqmITJU8n8bsWtS5DpNUyMrdQ/TZVtRMR0FCU2FmiHXq/d9wATdONuw1tfKN3qseYWslhQ0uHQz2H1rULpWUGqf+d6Q/3u9oYYUhV+aTcEwIDAQAB
-----END PUBLIC KEY-----
''';
        return pubkey;
      case 1:
        String pubkey = '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCxdFg2Ky1jLb89YEL9aRKlYWTyej5KQ0dnAp+ZKrnMFeR/vZ9WjIz5+9sFPUzKvmcdsOt1sQBCj5VIqwm3/bTtyBq9q4v5N8eYJk5WJeOLcFXbvP16viuMKPWyf3l3HDRx8WmFrTSdf3WFu8SZJcMTEBngO/XGgMyoYFuxWV8eswIDAQAB
-----END PUBLIC KEY-----
''';
        return pubkey;
      case 2:
        String pubkey = '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDNyQgKhSvYaVe9Z6zNzwyXVzMuHhW7/R91jXIvZ6dg5ExJ1BA61r+zsx/hOHWandRc66EnwAGr738n0bSfrKoNGCDVJ2s9RqOLhkMGJ/DjMSMRaKmWwkX0JdP09IPyUYWeNmkq/p8ZqlMKLzgITzi+gzO11I2vzDcSwsnTGlQuAQIDAQAB
-----END PUBLIC KEY-----
''';
        return pubkey;
      default:
    }
    return '';
  }
}
