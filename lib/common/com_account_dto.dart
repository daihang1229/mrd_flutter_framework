import 'dart:io';

import 'package:json_annotation/json_annotation.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

part 'com_account_dto.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)

class CommonAccountDto {
  int? accountType; //承运商编码
  String? accountCode; //承运商名称
  String? clientOsName =
      Platform.isAndroid ? "android" : "ios"; // 客户端操作系统iOS、Android; //承运商名称
  String? clientVersion = CommonChannel.clientVersion; //承运商名称
  String? carrierCode;
  String? source;

  CommonAccountDto({
    this.accountType,
    this.accountCode,
    this.carrierCode,
    this.clientOsName,
    this.clientVersion,
    this.source,
  }) {
    clientOsName = Platform.isAndroid ? "android" : "ios";
    clientVersion = CommonChannel.clientVersion; //承运商名称
    carrierCode = CommonChannel.carrierCode;

  }

  factory CommonAccountDto.fromJson(Map<String, dynamic> json) => _$CommonAccountDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CommonAccountDtoToJson(this);
}
