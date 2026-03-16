/// Transmit 网关 HttpBuilder
///
/// 继承 DriverAppWLWgHttpBuilder，配置 Transmit 网关专属参数
/// 用于 transmit.mrd.jd.com 网关的请求
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/gateways/transmit.dart

import 'package:dio/src/response.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

import '../api_net_types.dart';
import '../bean/api_net_common_response.dart';

/// Transmit 网关域名
const String transmitLopDn = 'transmit.mrd.jd.com';

/// Transmit 网关 HttpBuilder
///
/// 继承 DriverAppWLWgHttpBuilder，配置 Transmit 网关专属参数
/// 用于 transmit.mrd.jd.com 网关的请求
///
/// 参考 RailwayTransportHttpBuilder 模式实现
///
/// 使用示例:
/// ```dart
/// final builder = TransmitHttpBuilder(
///   httpNetType: HTTPNETTYPE.NORMAL,
///   success: (resp) {
///     final response = resp as ApiNetCommonResponse?;
///     // 处理成功
///   },
///   failure: (resp) {
///     // 处理失败
///   },
///   error: (resp, msg) {
///     // 处理错误
///   },
/// )..setPath(path)
///  ..addParams(accountDto)
///  ..addAllParams(params);
///
/// builder.create().sendToWgHttp();
/// ```
class TransmitHttpBuilder extends DriverAppWLWgHttpBuilder {
  /// 网络请求类型
  late HTTPNETTYPE httpNetType;

  /// 登录态失效标志
  static bool IS_LOGIN_STATUS_LOSE_EFFICACY = false;

  /// 构造函数 - 参考 RailwayTransportHttpBuilder 模式
  TransmitHttpBuilder({
    super.start,
    HTTPNETTYPE httpNetType = HTTPNETTYPE.NORMAL,
    Error? error,
    Success? success,
    Failure? failure,
    super.complete,
    super.wlwgError,
    String? lopDn,
  }) : super(
          error: (Response? response, String msg) {
            // 1. 处理 401 登录态失效
            if (response != null && response.statusCode == 401) {
              if (IS_LOGIN_STATUS_LOSE_EFFICACY) {
                // 已经失效了，不重复调用
                return;
              }
              print('登录态失效');
              IS_LOGIN_STATUS_LOSE_EFFICACY = true;
              return;
            }
            // 2. 处理空错误消息
            String errorMessage = StringUtils.checkStringEmpty(msg);
            if (errorMessage.isEmpty) {
              errorMessage = JDConstants.frame_wrong_data_text;
            }
            // 3. 调用原始回调
            if (error != null) {
              error.call(response, errorMessage);
            }
          },
          success: (resp) {
            if (success != null) {
              success.call(resp);
            }
          },
          failure: (res) {
            // 处理空失败消息
            if (res != null) {
              String errorMessage = StringUtils.checkStringEmpty(res.getResponseMessage());
              if (errorMessage.isEmpty) {
                errorMessage = JDConstants.frame_wrong_data_text;
              }
              res.setResponseMessage(errorMessage);
              if (failure != null) {
                failure.call(res);
              }
            } else {
              if (failure != null) {
                failure.call(res);
              }
            }
          },
        ) {
    // 4. 在构造函数体中赋值并配置
    this.httpNetType = httpNetType;
    switch (httpNetType) {
      case HTTPNETTYPE.NORMAL:
        setLopDn(lopDn ?? transmitLopDn)
            .setShowLog(BaseConfigArgs.isTest() || BaseConfigArgs.isPre())
            .setResponseTrans(ApiNetCommonResponse.fromJson);
        break;
      case HTTPNETTYPE.RESPONSEENCRYPT:
        setLopDn(lopDn ?? transmitLopDn)
            .setResponseEncryption(true)
            .setPublicKey(_publicKey)
            .setPkId(_pkId)
            .setShowLog(BaseConfigArgs.isTest())
            .setResponseTrans(ApiNetCommonResponse.fromJson);
        break;
      case HTTPNETTYPE.REQUESTENCRYPT:
        setLopDn(lopDn ?? transmitLopDn)
            .setRequestEncryption(true)
            .setPublicKey(_publicKey)
            .setPkId(_pkId)
            .setShowLog(BaseConfigArgs.isTest())
            .setResponseTrans(ApiNetCommonResponse.fromJson);
        break;
      default:
        break;
    }
  }

  /// Transmit 网关公钥（根据环境）
  String get _publicKey {
    switch (CommonChannel.developModeType) {
      case 0:
        return '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCaOZM+OAcz1WaP2D23+waUXz00xHgU5iJJf/cx0JKyXeUMHxqqZblldrpQFC14zzyAqmITJU8n8bsWtS5DpNUyMrdQ/TZVtRMR0FCU2FmiHXq/d9wATdONuw1tfKN3qseYWslhQ0uHQz2H1rULpWUGqf+d6Q/3u9oYYUhV+aTcEwIDAQAB
-----END PUBLIC KEY-----''';
      case 1:
        return '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCxdFg2Ky1jLb89YEL9aRKlYWTyej5KQ0dnAp+ZKrnMFeR/vZ9WjIz5+9sFPUzKvmcdsOt1sQBCj5VIqwm3/bTtyBq9q4v5N8eYJk5WJeOLcFXbvP16viuMKPWyf3l3HDRx8WmFrTSdf3WFu8SZJcMTEBngO/XGgMyoYFuxWV8eswIDAQAB
-----END PUBLIC KEY-----''';
      default:
        return '''-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDNyQgKhSvYaVe9Z6zNzwyXVzMuHhW7/R91jXIvZ6dg5ExJ1BA61r+zsx/hOHWandRc66EnwAGr738n0bSfrKoNGCDVJ2s9RqOLhkMGJ/DjMSMRaKmWwkX0JdP09IPyUYWeNmkq/p8ZqlMKLzgITzi+gzO11I2vzDcSwsnTGlQuAQIDAQAB
-----END PUBLIC KEY-----''';
    }
  }

  /// Transmit 网关 pkId（根据环境）
  String get _pkId {
    switch (CommonChannel.developModeType) {
      case 0:
        return '167';
      case 1:
        return '13';
      default:
        return '16';
    }
  }
}
