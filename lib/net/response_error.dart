import 'package:flutter_network/flutter_network.dart';
import 'package:mrd_flutter_framworks/net/base_resp.dart';
///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/response_error.dart
/// Description: 网络请求错误封装类
///
/// 提供统一的网络请求错误封装
/// 包含错误码、错误消息和扩展信息
///

/// ResponseError - 网络请求错误封装类
///
/// 封装网络请求的错误信息，包括错误码、错误消息和扩展信息
///
/// 核心功能:
/// - 提供统一的错误信息结构
/// - 支持扩展信息的传递
///
/// 错误码说明:
/// - -1: 服务器返回的错误码
/// - -2: 网络错误
/// - -3: 解析失败
/// - -4: 内容为空
class ResponseError {
  /// 错误码
  ///
  /// 标识错误的类型
  int code;

  /// 错误消息
  ///
  /// 描述错误的详细信息
  String message;

  /// 扩展信息
  ///
  /// 可选的额外错误信息
  String? ext;

  /// 原始响应
  /// baseResponse: BaseResponse? 原始响应对象
  BaseResponse? baseResponse;

  /// 构造函数
  ///
  /// 参数:
  /// - code: int 错误码
  /// - message: String 错误消息
  /// - ext: String? 扩展信息（可选）
  ResponseError(this.code, this.message, {this.ext, this.baseResponse});

  BaseResponse transBaseResponse() {
    final baseResponse = this.baseResponse;
    if (baseResponse != null) {
      return baseResponse;
    }

    return BaseResp(code: code, message: message, data: null);
  }
}
