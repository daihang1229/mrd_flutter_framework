import 'package:flutter_network/flutter_network.dart';
import 'package:jaguar_serializer/jaguar_serializer.dart';

part 'base_resp.jser.dart';

@GenSerializer(serializers: [WLWgErrorResponseJson])
class BaseRespSerializer extends BaseResponseJson<BaseResp> with _$BaseRespSerializer {}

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
}
