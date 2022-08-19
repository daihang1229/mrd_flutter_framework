import 'dart:async';
import 'dart:io';

import 'package:flutter_network/flutter_network.dart';
import 'package:jaguar_serializer/jaguar_serializer.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';
import 'package:encrypt/encrypt.dart';
import 'package:pointycastle/asymmetric/api.dart';

class BaseNet {
  String? lopDn;

  String? url;

  late String aeskey;
  late String aesiv;

  ///请求加密-1 报文加密-2 都加密-3
  int secretStatus = 0;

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

  void requestSecret() {
    secretStatus++;
  }

  void responseSecret() {
    secretStatus += 2;
  }

  void allSecret() {
    secretStatus = 3;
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

    if (secretStatus > 0) {
      builder.setPkId(_getPkid).setPublicKey(_getPublicKey);
      if (secretStatus != 2) {
        builder.setRequestEncryption(true);
      }
      if (secretStatus >= 2) {
        builder.setResponseEncryption(true).setHead(_getWlencryptedHeader());
      }
    }

    params?.forEach((key, value) {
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
        break;
      case 1:
        return '13';
      case 2:
        return '16';
      default:
    }
    return '';
  }

  ///
  /// description: aes加密
  ///
  String _cryptedAes(String fromString) {
    final key = Key.fromBase64(JDBase64Util.encodeBase64(aeskey));
    final iv = IV.fromBase64(JDBase64Util.encodeBase64(aesiv));
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS5'));
    final encrypted = encrypter.encrypt(fromString, iv: iv);
    return encrypted.base64;
  }

  ///
  /// description: aes解密
  ///
  String _decryptedAes(String fromString) {
    final key = Key.fromBase64(JDBase64Util.encodeBase64(aeskey));
    final iv = IV.fromBase64(JDBase64Util.encodeBase64(aesiv));
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS5'));
    final decrypted = encrypter.decrypt64(fromString, iv: iv);
    return decrypted;
  }

  ///
  /// description: 获取加密的heade
  ///
  Map<String, String> _getWlencryptedHeader() {
    String pubkey = _getPublicKey;
    String kpiid = _getPkid;
    aeskey = JDBase64Util.randomBit(16);
    aesiv = JDBase64Util.randomBit(16);
    String keyIV = aeskey + aesiv;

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
        break;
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
