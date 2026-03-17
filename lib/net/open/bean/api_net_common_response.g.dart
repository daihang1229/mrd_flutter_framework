// GENERATED CODE - DO NOT MODIFY BY HAND

part of './api_net_common_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiNetCommonResponse<T> _$ApiNetCommonResponseFromJson<T>(Map<String, dynamic> json) => ApiNetCommonResponse<T>(
      code: json['code'] as int?,
      message: json['message'] as String?,
      msg: json['msg'] as String?,
      data: json['data'],
    );

Map<String, dynamic> _$ApiNetCommonResponseToJson<T>(ApiNetCommonResponse<T> instance) => <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'msg': instance.msg,
      'data': instance.data,
    };
