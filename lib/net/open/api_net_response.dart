/// ApiNet 统一响应模型（简化版）
///
/// 提供统一的网络响应封装，只包含单一 data 字段
/// 列表数据由调用方定义包含 List 的 DTO 对象
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/api_net_response.dart

import 'package:flutter_network/src/abstract/BaseResponse.dart';
import 'package:flutter_network/src/wlwg/base/WLWgErrorResponse.dart';
import 'api_net_types.dart';

/// 统一响应模型（简化版）
///
/// 只包含一个 data 字段，所有响应数据都通过它承载
/// 如果需要列表，调用方定义包含 List 的 DTO
///
/// 泛型 [T] 表示业务数据的类型
///
/// 示例:
/// ```dart
/// // 单个对象请求
/// final resp = await TransmitGateway.create().requestWithCommonAccount<UserDto>(
///   UrlPath.getUserInfo,
///   businessParams: [queryDto],
///   respFormat: UserDto.fromJson,
/// );
/// if (resp.isSuccess) {
///   print(resp.data?.name);
/// }
///
/// // 列表请求 - 定义 List DTO
/// class UserListDto {
///   List<UserDto>? list;
///   int? total;
///   factory UserListDto.fromJson(Map<String, dynamic> json) => ...;
/// }
///
/// final resp = await TransmitGateway.create().requestWithCommonAccount<UserListDto>(
///   UrlPath.getUserList,
///   businessParams: [queryDto],
///   respFormat: UserListDto.fromJson,
/// );
/// if (resp.isSuccess) {
///   print(resp.data?.list?.length);  // 通过 data 访问列表
///   print(resp.data?.total);
/// }
/// ```
class ApiNetResponse<T> {
  /// 原始网关响应体
  ///
  /// 包含响应码、响应消息等基础信息
  BaseResponse? response;

  /// 业务数据（唯一数据字段）
  ///
  /// 无论是单个对象还是列表，都通过此字段承载
  /// 列表场景：T 定义为包含 List 的 DTO
  T? data;

  /// 错误对象
  ///
  /// 当请求失败时，错误信息存储在此字段
  ApiNetError? error;

  /// 位置等辅助信息
  ///
  /// 用于存储额外的定位信息等
  Map? loc;

  /// 构造函数
  ///
  /// 创建一个新的响应模型实例
  ApiNetResponse({
    this.response,
    this.data,
    this.error,
    this.loc,
  });

  /// 是否成功
  ///
  /// 当没有错误且有数据时返回 true
  bool get isSuccess => error == null && data != null;

  /// 是否失败
  ///
  /// 当有错误时返回 true
  bool get isFailure => error != null;

  /// 是否已取消
  ///
  /// 当错误类型为 cancelled 时返回 true
  bool get isCancelled => error?.type == ApiNetErrorType.cancelled;

  /// 获取错误消息
  ///
  /// 优先返回错误对象的消息，否则返回响应消息
  String? get errorMessage {
    if (error != null) {
      return error!.displayMessage;
    }
    return response?.getResponseMessage();
  }

  /// 获取响应码
  ///
  /// 返回响应对象的状态码
  int? get responseCode => response?.getResponseCode();

  /// 创建成功响应
  ///
  /// 便捷方法，用于创建成功的响应实例
  factory ApiNetResponse.success({
    BaseResponse? response,
    T? data,
    Map? loc,
  }) {
    return ApiNetResponse<T>(
      response: response,
      data: data,
      loc: loc,
    );
  }

  /// 创建失败响应
  ///
  /// 便捷方法，用于创建失败的响应实例
  factory ApiNetResponse.failure({
    BaseResponse? response,
    ApiNetError? error,
    Map? loc,
  }) {
    return ApiNetResponse<T>(
      response: response,
      error: error,
      loc: loc,
    );
  }

  /// 从网关错误创建响应
  ///
  /// 便捷方法，用于从网关错误响应创建失败实例
  factory ApiNetResponse.fromWlwgError(WLWgErrorResponse? wlwgError) {
    return ApiNetResponse<T>(
      error: ApiNetError(
        type: ApiNetErrorType.businessError,
        message: wlwgError?.zhDesc ?? wlwgError?.enDesc,
        code: wlwgError?.code,
        wlwgError: wlwgError,
      ),
    );
  }

  @override
  String toString() {
    if (isSuccess) {
      return 'ApiNetResponse<T>(success: true, data: $data)';
    }
    return 'ApiNetResponse<T>(success: false, error: $error)';
  }
}
