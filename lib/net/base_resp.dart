import 'package:flutter_network/flutter_network.dart';
import 'package:json_annotation/json_annotation.dart';

part 'base_resp.g.dart';

@JsonSerializable(explicitToJson: true)
class BaseResp extends WLWgResponseAndBusinessBean {
  @override
  int? code;

  String? message;

  Object? data;

  BaseResp({this.code, this.message, this.data});

  @override
  int? getResponseCode() {
    return code;
  }

  @override
  String? getResponseMessage() {
    return message;
  }

  factory BaseResp.fromJson(Map<String, dynamic> json) => _$BaseRespFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BaseRespToJson(this);
}
