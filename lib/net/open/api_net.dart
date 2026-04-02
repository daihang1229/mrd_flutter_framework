/// ApiNet 统一网络请求封装
///
/// 提供简洁的静态方法进行网络请求，支持 Transmit 和 Railway 网关
/// 支持链式调用配置扩展功能
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/api_net.dart

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_network/flutter_network.dart';
import 'package:jdl_design_flutter/components/index.dart';
import 'package:jpat_flutter_state_manage/src/uitls/first_screen_stat_helper.dart';

import 'api_net_cancel_token.dart';
import 'api_net_response.dart';
import 'api_net_types.dart';
import 'bean/api_net_common_response.dart';
import 'gateways/transmit.dart';
import 'gateways/railway.dart';

/// 网关构建器函数类型
///
/// [path] 请求路径
/// [httpNetType] 网络请求类型（加解密模式）
/// [success/failure/error] 回调函数
typedef WLWgHttpBuilder _GatewayBuilderFunc(
  String path, {
  required ApiNetType httpNetType,
  required void Function(dynamic) success,
  required void Function(dynamic) failure,
  required void Function(dynamic, String) error,
});

/// ApiNet 链式请求构建器
///
/// 支持链式调用配置扩展功能
///
/// **使用示例：**
/// ```dart
/// // 单个对象请求
/// final resp = await ApiNet.transmit<UserDto>(
///   '/api/user',
///   respFormat: UserDto.fromJson,  // 直接传递 fromJson
/// ).execute();
///
/// // 列表数据请求
/// final resp = await ApiNet.transmit<List<UserDto>>(
///   '/api/users',
///   respFormat: UserDto.fromJson,
///   isResponseList: true,  // 标记为列表
/// ).execute();
///
/// // 带首屏统计的请求
/// final resp = await ApiNet.transmit<UserDto>(
///   '/api/user',
///   respFormat: UserDto.fromJson,
/// ).withStat(statHelper).execute();
///
/// // 带取消令牌的请求
/// final cancelToken = ApiNetCancelToken();
/// final resp = await ApiNet.transmit<UserDto>(
///   '/api/user',
///   respFormat: UserDto.fromJson,
/// ).withCancelToken(cancelToken).execute();
///
/// // 取消请求
/// cancelToken.cancel('用户离开页面');
/// ```
class ApiNetRequest<T> {
  final String _path;
  final ApiNetType _httpNetType;
  final dynamic _accountDto;
  final List<dynamic>? _params;
  final T Function(Map<String, dynamic>)? _respFormat; // 简化：直接接收 fromJson
  final bool _isResponseList; // 新增：区分单个对象/列表
  final _GatewayBuilderFunc _gatewayBuilder;

  // 扩展功能（通过链式调用配置）
  FirstScreenStatHelper? _statHelper;
  ApiNetCancelToken? _cancelToken;

  ApiNetRequest._({
    required String path,
    required ApiNetType httpNetType,
    dynamic accountDto,
    List<dynamic>? params,
    T Function(Map<String, dynamic>)? respFormat,
    bool isResponseList = false,
    required _GatewayBuilderFunc gatewayBuilder,
  })  : _path = path,
        _httpNetType = httpNetType,
        _accountDto = accountDto,
        _params = params,
        _respFormat = respFormat,
        _isResponseList = isResponseList,
        _gatewayBuilder = gatewayBuilder;

  /// 配置首屏统计
  ///
  /// [helper] 首屏统计帮助类，通过 helper 非空判断是否启用网络耗时统计
  ApiNetRequest<T> withStat(FirstScreenStatHelper helper) {
    _statHelper = helper;
    return this;
  }

  /// 配置取消令牌
  ///
  /// [token] 取消令牌，当 token.cancel() 被调用时，请求会被取消。
  /// 多个请求可以共享同一个 Token，实现批量取消。
  ///
  /// **使用示例：**
  /// ```dart
  /// final cancelToken = ApiNetCancelToken();
  ///
  /// final resp = await ApiNet.transmit<UserDto>(
  ///   '/api/user',
  ///   respFormat: UserDto.fromJson,
  /// ).withCancelToken(cancelToken).execute();
  ///
  /// // 取消请求
  /// cancelToken.cancel('用户离开页面');
  /// ```
  ApiNetRequest<T> withCancelToken(ApiNetCancelToken token) {
    _cancelToken = token;
    return this;
  }

  /// 执行请求
  Future<ApiNetResponse<T>> execute() {
    return ApiNet._doExecute<T>(
      _gatewayBuilder,
      _path,
      httpNetType: _httpNetType,
      accountDto: _accountDto,
      params: _params,
      respFormat: _respFormat,
      isResponseList: _isResponseList,
      statHelper: _statHelper,
      cancelToken: _cancelToken,
    );
  }
}

/// ApiNet 统一网络请求封装
///
/// 提供简洁的静态方法进行网络请求
class ApiNet {
  ApiNet._();

  // ========== Transmit 网关请求 ==========

  /// Transmit 网关请求（返回 RequestBuilder 支持链式调用）
  ///
  /// **使用示例：**
  /// ```dart
  /// // 单个对象
  /// final resp = await ApiNet.transmit<UserDto>(
  ///   '/api/user',
  ///   respFormat: UserDto.fromJson,
  /// ).execute();
  ///
  /// // 列表数据
  /// final resp = await ApiNet.transmit<List<UserDto>>(
  ///   '/api/users',
  ///   respFormat: UserDto.fromJson,
  ///   isResponseList: true,
  /// ).execute();
  ///
  /// // 带首屏统计
  /// final resp = await ApiNet.transmit<UserDto>(
  ///   '/api/user',
  ///   respFormat: UserDto.fromJson,
  /// ).withStat(statHelper).execute();
  /// ```
  ///
  /// [path] API 路径
  /// [httpNetType] 网络请求类型
  /// [accountDto] 账户参数，非空时自动添加
  /// [params] 业务参数列表
  /// [respFormat] 响应数据转换函数（直接传递 XxxDto.fromJson）
  /// [isResponseList] 是否为列表响应，默认 false
  static ApiNetRequest<T> transmit<T>(
    String path, {
    ApiNetType httpNetType = ApiNetType.NORMAL,
    dynamic accountDto,
    List<dynamic>? params,
    T Function(Map<String, dynamic>)? respFormat,
    bool isResponseList = false,
  }) {
    return ApiNetRequest<T>._(
      path: path,
      httpNetType: httpNetType,
      accountDto: accountDto,
      params: params,
      respFormat: respFormat,
      isResponseList: isResponseList,
      gatewayBuilder: _createTransmitBuilder,
    );
  }

  // ========== Railway 网关请求 ==========

  /// Railway 网关请求（返回 RequestBuilder 支持链式调用）
  ///
  /// **使用示例：**
  /// ```dart
  /// // 单个对象
  /// final resp = await ApiNet.railway<UserDto>(
  ///   '/api/user',
  ///   respFormat: UserDto.fromJson,
  /// ).execute();
  ///
  /// // 列表数据
  /// final resp = await ApiNet.railway<List<UserDto>>(
  ///   '/api/users',
  ///   respFormat: UserDto.fromJson,
  ///   isResponseList: true,
  /// ).execute();
  /// ```
  ///
  /// [path] API 路径
  /// [httpNetType] 网络请求类型
  /// [accountDto] 账户参数，非空时自动添加
  /// [params] 业务参数列表
  /// [respFormat] 响应数据转换函数（直接传递 XxxDto.fromJson）
  /// [isResponseList] 是否为列表响应，默认 false
  static ApiNetRequest<T> railway<T>(
    String path, {
    ApiNetType httpNetType = ApiNetType.NORMAL,
    dynamic accountDto,
    List<dynamic>? params,
    T Function(Map<String, dynamic>)? respFormat,
    bool isResponseList = false,
  }) {
    return ApiNetRequest<T>._(
      path: path,
      httpNetType: httpNetType,
      accountDto: accountDto,
      params: params,
      respFormat: respFormat,
      isResponseList: isResponseList,
      gatewayBuilder: _createRailwayBuilder,
    );
  }

  // ========== 内部方法 ==========

  /// 内部：创建 Transmit Builder（包含 httpNetType 参数）
  static WLWgHttpBuilder _createTransmitBuilder(
    String path, {
    required void Function(dynamic) success,
    required void Function(dynamic) failure,
    required void Function(dynamic, String) error,
    required ApiNetType httpNetType,
  }) {
    return TransmitHttpBuilder(
      httpNetType: httpNetType,
      success: success,
      failure: failure,
      error: error,
    )..setPath(path);
  }

  /// 内部：创建 Railway Builder（包含 httpNetType 参数）
  static WLWgHttpBuilder _createRailwayBuilder(
    String path, {
    required void Function(dynamic) success,
    required void Function(dynamic) failure,
    required void Function(dynamic, String) error,
    required ApiNetType httpNetType,
  }) {
    return RailwayHttpBuilder(
      httpNetType: httpNetType,
      success: success,
      failure: failure,
      error: error,
    )..setPath(path);
  }

  /// 内部执行方法
  static Future<ApiNetResponse<T>> _doExecute<T>(
    _GatewayBuilderFunc gatewayBuilder,
    String path, {
    required ApiNetType httpNetType,
    dynamic accountDto,
    List<dynamic>? params,
    T Function(Map<String, dynamic>)? respFormat,
    bool isResponseList = false,
    FirstScreenStatHelper? statHelper,
    ApiNetCancelToken? cancelToken,
  }) {
    final completer = Completer<ApiNetResponse<T>>();
    final response = ApiNetResponse<T>();

    // 检查是否已经取消
    if (cancelToken?.isCancelled == true) {
      response.error = ApiNetError(
        type: ApiNetErrorType.cancelled,
        message: cancelToken!.reason ?? '请求已取消',
      );
      completer.complete(response);
      return completer.future;
    }

    final int startTime = DateTime.now().millisecondsSinceEpoch;

    // 取消回调
    void cancelCallback(String? reason) {
      if (!completer.isCompleted) {
        response.error = ApiNetError(
          type: ApiNetErrorType.cancelled,
          message: reason ?? '请求已取消',
        );
        completer.complete(response);
      }
    }

    // 注册取消回调
    if (cancelToken != null) {
      cancelToken.registerCallback(cancelCallback);
    }

    final builder = gatewayBuilder(
      path,
      httpNetType: httpNetType,
      success: (resp) {
        // 取消回调注册
        cancelToken?.unregisterCallback(cancelCallback);

        // 已取消或已完成，不处理
        if (completer.isCompleted) return;

        _handleSuccess(
          resp,
          response,
          completer,
          respFormat,
          isResponseList,
          statHelper,
          startTime,
          path,
        );
      },
      failure: (res) {
        cancelToken?.unregisterCallback(cancelCallback);
        if (completer.isCompleted) return;
        _handleFailure(res, response, completer);
      },
      error: (resp, msg) {
        cancelToken?.unregisterCallback(cancelCallback);
        if (completer.isCompleted) return;
        _handleError(resp, msg, response, completer);
      },
    );

    // 添加账户参数
    if (accountDto != null) {
      builder.addParams(accountDto);
    }

    // 添加业务参数
    if (params != null && params.isNotEmpty) {
      builder.addAllParams(params);
    }

    // 发送请求
    builder.create().sendToWgHttp();

    return completer.future;
  }

  // ========== 响应处理方法 ==========

  /// 处理成功响应
  static void _handleSuccess<T>(
    dynamic resp,
    ApiNetResponse<T> response,
    Completer<ApiNetResponse<T>> completer,
    T Function(Map<String, dynamic>)? respFormat,
    bool isResponseList, // 新增参数
    FirstScreenStatHelper? statHelper,
    int startTime,
    String path,
  ) {
    try {
      // 首屏统计处理 - 增加 enabled 判断
      if (statHelper != null && statHelper.enabled && !statHelper.hasReported) {
        final int endTime = DateTime.now().millisecondsSinceEpoch;
        final int netCost = endTime - startTime;
        statHelper.addApiCost(netCost, path, endTime);
        // 页面渲染完成后记录渲染结束
        WidgetsBinding.instance.addPostFrameCallback((_) {
          statHelper.endRender();
        });
      }

      final commonResp = resp as ApiNetCommonResponse?;
      response.response = commonResp;

      if (commonResp?.data == null) {
        completer.complete(response);
        return;
      }

      if (respFormat == null) {
        response.data = commonResp!.data as T;
        completer.complete(response);
        return;
      }

      // 根据 isResponseList 处理数据
      if (isResponseList) {
        // 列表处理：遍历并转换每个元素
        final list = commonResp!.data as List;
        final items = list.map((e) => respFormat(e as Map<String, dynamic>)).toList();
        response.data = items as T;
      } else {
        // 单对象处理
        final data = respFormat(commonResp!.data as Map<String, dynamic>);
        response.data = data;
      }

      completer.complete(response);
    } catch (e) {
      response.error = ApiNetError(
        type: ApiNetErrorType.parseError,
        message: '数据解析失败: $e',
        originalError: e,
      );
      completer.completeError(response);
    }
  }

  /// 处理失败响应
  static void _handleFailure<T>(
    dynamic res,
    ApiNetResponse<T> response,
    Completer<ApiNetResponse<T>> completer,
  ) {
    final commonResp = res as ApiNetCommonResponse?;
    response.response = commonResp;
    response.error = ApiNetError(
      type: ApiNetErrorType.businessError,
      message: commonResp?.getResponseMessage() ?? '请求失败',
      code: commonResp?.getResponseCode(),
      response: commonResp,
    );
    completer.completeError(response);
  }

  /// 处理错误
  static void _handleError<T>(
    dynamic resp,
    String msg,
    ApiNetResponse<T> response,
    Completer<ApiNetResponse<T>> completer,
  ) {
    response.error = ApiNetError(
      type: ApiNetErrorType.networkError,
      message: msg,
      originalError: resp,
    );
    completer.completeError(response);
  }

  // ========== 错误处理工具 ==========

  /// 处理异常（显示 Toast）
  static void handleException(
    Object e, {
    bool showToast = false,
    String apiKeyDes = '',
  }) {
    if (!showToast) return;

    final prefix = apiKeyDes.isEmpty ? '' : '$apiKeyDes: ';
    final msg = getExceptionMsg(e, apiKeyDes: apiKeyDes);

    if (msg.isNotEmpty) {
      JDLToast.showText('$prefix$msg');
    }
  }

  /// 获取异常消息
  static String getExceptionMsg(
    Object e, {
    String apiKeyDes = '',
  }) {
    final prefix = apiKeyDes.isEmpty ? '' : '$apiKeyDes: ';

    if (e is ApiNetResponse && e.error != null) {
      debugPrint(e.toString());
      final errorMsg = e.error!.message?.isNotEmpty == true
          ? e.error!.message!
          : e.error!.displayMessage;
      return '$prefix$errorMsg';
    }

    return '$prefix网络连接失败';
  }
}
