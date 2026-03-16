// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountDto _$AccountDtoFromJson(Map<String, dynamic> json) => AccountDto(
      accountCode: json['accountCode'] as String?,
      accountType: (json['accountType'] as num?)?.toInt(),
      clientOsName: json['clientOsName'] as String?,
      clientVersion: json['clientVersion'] as String?,
      carrierCode: json['carrierCode'] as String?,
      source: json['source'] as String?,
    );

Map<String, dynamic> _$AccountDtoToJson(AccountDto instance) => <String, dynamic>{
      'accountCode': instance.accountCode,
      'accountType': instance.accountType,
      'clientOsName': instance.clientOsName,
      'clientVersion': instance.clientVersion,
      'carrierCode': instance.carrierCode,
      'source': instance.source,
    };
