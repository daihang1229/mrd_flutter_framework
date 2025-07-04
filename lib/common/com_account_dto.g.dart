// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'com_account_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommonAccountDto _$CommonAccountDtoFromJson(Map<String, dynamic> json) =>
    CommonAccountDto(
      accountType: (json['accountType'] as num?)?.toInt(),
      accountCode: json['accountCode'] as String?,
      carrierCode: json['carrierCode'] as String?,
      clientOsName: json['clientOsName'] as String?,
      clientVersion: json['clientVersion'] as String?,
      source: json['source'] as String?,
    );

Map<String, dynamic> _$CommonAccountDtoToJson(CommonAccountDto instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('accountType', instance.accountType);
  writeNotNull('accountCode', instance.accountCode);
  writeNotNull('clientOsName', instance.clientOsName);
  writeNotNull('clientVersion', instance.clientVersion);
  writeNotNull('carrierCode', instance.carrierCode);
  writeNotNull('source', instance.source);
  return val;
}
