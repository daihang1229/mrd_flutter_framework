import 'dart:io';

import 'package:json_annotation/json_annotation.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

part 'com_account_dto.g.dart';

/// 通用账户信息数据传输对象
///
/// 用于网络请求中携带账户相关的通用信息
@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CommonAccountDto {
  /// 账户类型
  int? accountType;

  /// 账户编码（用户PIN码）
  String? accountCode;

  /// 客户端操作系统名称（iOS/Android）
  String? clientOsName;

  /// 客户端版本号
  String? clientVersion;

  /// 承运商编码
  String? carrierCode;

  /// 承运商类型
  int? carrierType;

  /// 请求来源
  String? source;

  CommonAccountDto({
    this.accountType,
    this.accountCode,
    this.clientOsName,
    this.clientVersion,
    this.carrierCode,
    this.carrierType,
    this.source,
  }) {
    clientOsName = Platform.isAndroid ? "android" : "ios";
    clientVersion = CommonChannel.clientVersion;
    carrierCode = CommonChannel.carrierCode;
  }

  factory CommonAccountDto.fromJson(Map<String, dynamic> json) => _$CommonAccountDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CommonAccountDtoToJson(this);
}
