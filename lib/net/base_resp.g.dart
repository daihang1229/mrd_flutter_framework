// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResp _$BaseRespFromJson(Map<String, dynamic> json) => BaseResp(
      code: (json['code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'],
    )..errorResponse = json['error_response'] == null
        ? null
        : WLWgErrorResponse.fromJson(
            json['error_response'] as Map<String, dynamic>,
          );

Map<String, dynamic> _$BaseRespToJson(BaseResp instance) => <String, dynamic>{
      'error_response': instance.errorResponse,
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };
