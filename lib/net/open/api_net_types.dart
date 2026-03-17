/// ApiNet 类型定义
///
/// 定义网络请求相关的枚举、类型别名等
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/api_net_types.dart

import 'package:flutter_network/src/abstract/BaseResponse.dart';
import 'package:flutter_network/src/wlwg/base/WLWgErrorResponse.dart';

/// 网络请求类型枚举
///
/// 用于指定请求的加解密模式
enum HTTPNETTYPE {
  /// 普通请求（无加解密）
  NORMAL,

  /// 请求体加密
  REQUESTENCRYPT,

  /// 响应体解密
  RESPONSEENCRYPT,
}

/// 响应数据转换函数类型
///
/// 用于将响应数据转换为目标类型 T
///
/// 参数:
/// - [body] 响应数据（可以是 Map 或 List，由调用方自行处理）
///
/// 返回值:
/// - 转换后的目标类型 T
///
/// 使用示例:
/// ```dart
/// // 单个对象响应
/// final resp = await apiNet.request<UserDto>(
///   path,
///   respFormat: (body) => UserDto.fromJson(body as Map<String, dynamic>),
/// );
///
/// // 列表响应
/// final resp = await apiNet.request<List<ItemDto>>(
///   path,
///   respFormat: (body) => (body as List).map((e) => ItemDto.fromJson(e)).toList(),
/// );
/// ```
typedef ApiNetResponseTrans<T> = T Function(dynamic body);

/// 验证状态码函数类型
///
/// 用于自定义 HTTP 状态码验证逻辑
///
/// 参数:
/// - [status] HTTP 状态码
///
/// 返回值:
/// - true 表示状态码有效，false 表示无效
typedef ApiNetValidateStatus = bool Function(int? status);

/// 网络请求错误类型
enum ApiNetErrorType {
  /// 网络错误
  networkError,

  /// 数据解析错误
  parseError,

  /// 业务错误
  businessError,

  /// 登录过期
  loginExpired,

  /// 请求被取消
  cancelled,

  /// 未知错误
  unknown,
}

/// 网络请求错误类
///
/// 封装网络请求过程中的错误信息
class ApiNetError {
  /// 错误类型
  final ApiNetErrorType type;

  /// 错误消息
  final String? message;

  /// 错误码
  final int? code;

  /// 原始错误对象
  final Object? originalError;

  /// 原始响应对象
  final BaseResponse? response;

  /// 网关错误响应
  final WLWgErrorResponse? wlwgError;

  const ApiNetError({
    this.type = ApiNetErrorType.unknown,
    this.message,
    this.code,
    this.originalError,
    this.response,
    this.wlwgError,
  });

  /// 获取错误描述
  String get displayMessage {
    if (message != null && message!.isNotEmpty) {
      return message!;
    }
    switch (type) {
      case ApiNetErrorType.networkError:
        return '网络连接失败';
      case ApiNetErrorType.parseError:
        return '数据解析失败';
      case ApiNetErrorType.businessError:
        return '请求失败';
      case ApiNetErrorType.loginExpired:
        return '登录已过期';
      case ApiNetErrorType.cancelled:
        return '请求已取消';
      case ApiNetErrorType.unknown:
      default:
        return '未知错误';
    }
  }

  @override
  String toString() {
    return 'ApiNetError(type: $type, message: $message, code: $code)';
  }
}
