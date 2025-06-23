///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/base_resp.dart
/// Description: 网络请求响应基础类
///
/// 提供统一的网络请求响应封装
/// 支持JSON序列化和反序列化
/// 继承自WLWgResponseAndBusinessBean，用于网络请求框架
///
import 'package:flutter_network/flutter_network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'base_resp.g.dart';

/// BaseResp - 网络请求响应基础类
///
/// 封装网络请求的响应数据，包括状态码、消息和数据
/// 支持JSON序列化和反序列化
///
/// 核心功能:
/// - 提供统一的响应数据结构
/// - 实现WLWgResponseAndBusinessBean接口
/// - 支持JSON序列化和反序列化
///
/// 字段说明:
/// - code: 响应状态码，1表示成功
/// - message: 响应消息
/// - data: 响应数据，可以是任意类型
@JsonSerializable(explicitToJson: true)
class BaseResp extends WLWgResponseAndBusinessBean {
  /// 响应状态码
  ///
  /// 1表示成功，其他值表示失败
  @override
  int? code;

  /// 响应消息
  ///
  /// 成功或失败的描述信息
  String? message;

  /// 响应数据
  ///
  /// 可以是任意类型的数据对象
  Object? data;

  /// 构造函数
  ///
  /// 参数:
  /// - code: int? 响应状态码
  /// - message: String? 响应消息
  /// - data: Object? 响应数据
  BaseResp({this.code, this.message, this.data});

  /// 获取响应状态码
  ///
  /// 实现WLWgResponseAndBusinessBean接口的方法
  ///
  /// 返回值:
  /// - int? 响应状态码
  @override
  int? getResponseCode() {
    return code;
  }

  /// 获取响应消息
  ///
  /// 实现WLWgResponseAndBusinessBean接口的方法
  ///
  /// 返回值:
  /// - String? 响应消息
  @override
  String? getResponseMessage() {
    return message;
  }

  /// 从JSON创建BaseResp对象
  ///
  /// 参数:
  /// - json: Map<String, dynamic> JSON对象
  ///
  /// 返回值:
  /// - BaseResp 创建的BaseResp对象
  factory BaseResp.fromJson(Map<String, dynamic> json) =>
      _$BaseRespFromJson(json);

  /// 将BaseResp对象转换为JSON
  ///
  /// 返回值:
  /// - Map<String, dynamic> JSON对象
  @override
  Map<String, dynamic> toJson() => _$BaseRespToJson(this);
}
