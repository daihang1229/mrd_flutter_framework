///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/base_net.dart
/// Description: 网络请求基础类
///
/// 提供统一的网络请求封装，支持不同服务域的请求
/// 支持请求和响应加密，支持列表和对象的自动解析
/// 基于WLWgHttpBuilder构建，提供流式API调用方式
///
import 'dart:async';
import 'dart:io';

import 'package:encrypt/encrypt.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';
import 'package:pointycastle/asymmetric/api.dart';

/// JSON对象转换函数类型定义
///
/// 用于将JSON Map转换为指定类型的对象
typedef FromJson<T> = T Function(Map<String, dynamic> json);

/// 对象转JSON函数类型定义
///
/// 用于将对象转换为JSON Map
typedef ToJson<T> = Map<String, dynamic> Function(T object);

/// 服务域类型枚举
///
/// 定义了不同的服务域类型，用于指定请求的目标服务
enum LopDnType {
  vehicle, //# 承运商管理
  transmit, //运输
  airline, //航空
  railway, //铁路
}

/// BaseNet - 网络请求基础类
///
/// 提供统一的网络请求封装，支持不同服务域的请求
/// 支持请求和响应加密，支持列表和对象的自动解析
///
/// 核心功能:
/// - 支持多种服务域请求（车辆、运输、航空、铁路）
/// - 支持请求和响应加密
/// - 支持对象和列表的自动解析
/// - 提供流式API调用方式
///
/// 泛型参数:
/// - T: 响应数据类型
///
/// 使用示例:
/// ```dart
/// BaseNet<UserInfo>.transmit()
///   .method("user/info")
///   .addParam({"userId": "123"})
///   .responseFormat((json) => UserInfo.fromJson(json))
///   .request()
///   .then((userInfo) {
///     // 处理用户信息
///   });
/// ```
class BaseNet<T> {
  /// 服务域名
  String? _lopDn;

  /// 请求路径
  String? _url;

  /// 请求参数列表
  final List<dynamic> _params = [];

  /// 响应数据转换函数
  ResponseTrans<T>? _respFormat;

  /// AES加密密钥
  late String _aeskey;

  /// AES加密向量
  late String _aesiv;

  /// 加密状态
  /// 请求加密-1 报文加密-2 都加密-3
  int _secretStatus = 0;

  /// 创建运输服务域的网络请求
  ///
  /// 设置服务域为运输服务域
  BaseNet.transmit() {
    _lopDn = 'transmit.mrd.jd.com';
  }

  /// 创建车辆服务域的网络请求
  ///
  /// 设置服务域为车辆服务域
  BaseNet.vehicle() {
    _lopDn = 'vehicle.mrd.com';
  }

  /// 创建航空服务域的网络请求
  ///
  /// 设置服务域为航空服务域
  BaseNet.airline() {
    _lopDn = 'airline.mrd.jd.com';
  }

  /// 创建铁路服务域的网络请求
  ///
  /// 设置服务域为铁路服务域
  BaseNet.railway() {
    _lopDn = 'railway.mrd.jd.com';
  }

  /// 创建运输服务域的网络请求
  ///
  /// 设置服务域为运输服务域
  BaseNet.trackIndividualDriver() {
    _lopDn = 'track.individualdriver.mrd.jd.com';
  }

  /// 设置请求方法路径
  ///
  /// 参数:
  /// - url: String 请求路径
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> method(String url) {
    this._url = url;
    return this;
  }

  /// 设置请求加密
  ///
  /// 启用请求参数加密
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> requestSecret() {
    _secretStatus++;
    return this;
  }

  /// 设置响应加密
  ///
  /// 启用响应数据加密
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> responseSecret() {
    _secretStatus += 2;
    return this;
  }

  /// 设置全部加密
  ///
  /// 同时启用请求参数和响应数据加密
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> allSecret() {
    _secretStatus = 3;
    return this;
  }

  /// 添加请求参数
  ///
  /// 参数:
  /// - param: dynamic 请求参数
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> addParam(dynamic param) {
    _params.add(param);
    return this;
  }

  /// 设置响应格式转换函数
  ///
  /// 参数:
  /// - respFormat: ResponseTrans<T>? 响应数据转换函数
  ///
  /// 返回值:
  /// - BaseNet<T> 当前对象，用于链式调用
  BaseNet<T> responseFormat(ResponseTrans<T>? respFormat) {
    _respFormat = respFormat;
    return this;
  }

  /// 发送请求并获取列表数据
  ///
  /// 发送网络请求并将响应数据解析为指定类型的列表
  /// 如果设置了responseFormat，则会对列表中的每个元素进行转换
  ///
  /// 返回值:
  /// - Future<List<T>> 包含指定类型对象的列表的Future
  ///
  /// 错误码:
  /// - -1: 服务器返回的错误码
  /// - -2: 网络错误
  /// - -3: 解析失败
  /// - -4: 内容为空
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
            T t = _respFormat?.call(element as Map<String, dynamic>) as T;
            result.add(t);
          }

          completer.complete(result);
        } else {
          completer.completeError(ResponseError(-4, '内容为空', baseResponse: resp));
        }
      } catch (e) {
        completer.completeError(ResponseError(-3, '解析失败', baseResponse: resp));
      }
    }, failure: (resp) {
      completer.completeError(ResponseError(resp?.getResponseCode() ?? -1, resp?.getResponseMessage() ?? '', baseResponse: resp));
    }, error: (resp, msg) {
      completer.completeError(ResponseError(-2, msg, ext: resp?.statusMessage));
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
        .setResponseTrans(BaseResp.fromJson)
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
    builder.addAllParams(_params);
    builder.create().sendToWgHttp();

    return completer.future;
  }

  /// 发送请求并获取单个对象数据
  ///
  /// 发送网络请求并将响应数据解析为指定类型的对象
  /// 如果设置了responseFormat，则会对响应数据进行转换
  ///
  /// 返回值:
  /// - Future<T> 包含指定类型对象的Future
  ///
  /// 错误码:
  /// - -1: 服务器返回的错误码
  /// - -2: 网络错误
  /// - -3: 解析失败
  /// - -4: 内容为空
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
          T t = _respFormat?.call(data as Map<String, dynamic>) as T;
          completer.complete(t);
        } else {
          completer.completeError(ResponseError(-4, '内容为空', baseResponse: resp));
        }
      } catch (e) {
        completer.completeError(ResponseError(-3, '解析失败', baseResponse: resp));
      }
    }, failure: (resp) {
      completer.completeError(ResponseError(resp?.getResponseCode() ?? -1, resp?.getResponseMessage() ?? '', baseResponse: resp));
    }, error: (resp, msg) {
      completer.completeError(ResponseError(-2, msg, ext: resp?.statusMessage));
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
        .setResponseTrans(BaseResp.fromJson)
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
    builder.addAllParams(_params);
    builder.create().sendToWgHttp();

    return completer.future;
  }

  /// 获取公钥ID
  ///
  /// 根据当前环境类型返回对应的公钥ID
  ///
  /// 返回值:
  /// - String 公钥ID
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

  /// 获取服务域名
  ///
  /// 根据服务域类型和当前环境返回对应的服务域名
  ///
  /// 参数:
  /// - type: LopDnType 服务域类型
  ///
  /// 返回值:
  /// - String 服务域名
  ///
  /// 异常:
  /// - Exception 当指定的服务域类型无效时抛出异常
  static String modeLopDn(LopDnType type) {
    Map map = {
      LopDnType.vehicle: {0: 'vehicle.mrd.com', 1: 'vehicle.mrd.com'},
      LopDnType.transmit: {0: 'transmit.mrd.jd.com', 1: 'returntest.transmit.mrd.jd.com'},
      LopDnType.airline: {0: 'airline.mrd.jd.com', 1: 'airline.mrd.jd.com'},
      LopDnType.railway: {0: 'railway.mrd.jd.com', 1: 'railway.mrd.jd.com'},
    };
    if (map[type] == null) {
      throw Exception('请正确指定服务域LopDnType字段');
    }
    return map[type]![CommonChannel.returnTest];
  }

  /// 获取加密的请求头
  ///
  /// 生成加密通信所需的请求头信息，包括密文和公钥ID
  /// 使用RSA加密算法对AES密钥和向量进行加密
  ///
  /// 流程:
  /// 1. 随机生成AES密钥和向量
  /// 2. 使用RSA公钥加密AES密钥和向量
  /// 3. 将加密后的内容和公钥ID作为请求头返回
  ///
  /// 返回值:
  /// - Map<String, String> 包含密文和公钥ID的请求头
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

  /// 获取RSA公钥
  ///
  /// 根据当前环境类型返回对应的RSA公钥
  /// 用于加密通信中的AES密钥和向量
  ///
  /// 返回值:
  /// - String RSA公钥字符串（PEM格式）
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

  static void handleException(Object e, {bool showToast = true, String apiKeyDes = ''}) {
    if (!showToast) return;
    String prefix = apiKeyDes.isEmpty ? '' : '$apiKeyDes: ';
    if (e is ResponseError) {
      String msg = '$prefix${e.message}';
      JDLToast.showText(msg);
    } else if (e is BaseLoadingException) {
      String msg = '$prefix${e.message}';
      JDLToast.showText(msg);
    } else if (e is BaseResponse) {
      String msg = '$prefix${e.getResponseMessage()}';
      JDLToast.showText(msg);
    } else {
      JDLToast.showText('$prefix网络连接失败');
    }
  }

  static String getExceptionMsg(Object e, {String apiKeyDes = ''}) {
    String prefix = apiKeyDes.isEmpty ? '' : '$apiKeyDes: ';
    String msg = '';
    if (e is ResponseError) {
      msg = '$prefix${e.message}';
    } else if (e is BaseLoadingException) {
      msg = '$prefix${e.message}';
    }  else if (e is BaseResponse) {
      msg = '$prefix${e.getResponseMessage()}';
    }  else {
      msg = '$prefix网络连接失败';
    }
    return msg;
  }
}
