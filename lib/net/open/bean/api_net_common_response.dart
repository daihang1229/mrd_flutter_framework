/// ApiNet 通用响应包装类
///
/// 用于承载网关响应中的业务数据
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/api_net_common_response.dart

import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_network/src/wlwg/base/WLWgResponseAndBusinessBean.dart';

part './api_net_common_response.g.dart';

/// 通用业务响应类
///
/// 继承自 [WLWgResponseAndBusinessBean]，添加通用的 `data` 字段
/// 用于承载后端返回的业务数据
@JsonSerializable(explicitToJson: true)
class ApiNetCommonResponse<T> extends WLWgResponseAndBusinessBean {
  /// 业务数据
  ///
  /// 可能是单个对象、列表或其他类型的数据
  dynamic data;

  ApiNetCommonResponse({this.data}) : super();

  /// 从 JSON Map 创建实例
  factory ApiNetCommonResponse.fromJson(Map<String, dynamic> json) => _$ApiNetCommonResponseFromJson(json);

  /// 转换为 JSON Map
  @override
  Map<String, dynamic> toJson() => _$ApiNetCommonResponseToJson(this);
}
