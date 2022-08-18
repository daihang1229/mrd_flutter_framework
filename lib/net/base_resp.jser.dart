// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_resp.dart';

// **************************************************************************
// JaguarSerializerGenerator
// **************************************************************************

abstract class _$BaseRespSerializer implements Serializer<BaseResp> {
  Serializer<WLWgErrorResponse?>? __wLWgErrorResponseJson;
  Serializer<WLWgErrorResponse?> get _wLWgErrorResponseJson =>
      __wLWgErrorResponseJson ??= WLWgErrorResponseJson();
  @override
  Map<String, dynamic>? toMap(BaseResp? model) {
    if (model == null) return null;
    Map<String, dynamic> ret = <String, dynamic>{};
    setMapValue(ret, 'code', model.code);
    setMapValue(ret, 'message', model.message);
    setMapValue(ret, 'data', passProcessor.serialize(model.data));
    setMapValue(ret, 'error_response',
        _wLWgErrorResponseJson.toMap(model.errorResponse));
    return ret;
  }

  @override
  BaseResp? fromMap(Map? map) {
    if (map == null) return null;
    final obj = BaseResp();
    obj.code = map['code'] as int?;
    obj.message = map['message'] as String?;
    obj.data = passProcessor.deserialize(map['data']) as Object?;
    obj.errorResponse =
        _wLWgErrorResponseJson.fromMap(map['error_response'] as Map?);
    return obj;
  }
}
