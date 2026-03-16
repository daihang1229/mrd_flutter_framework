/// 账户数据传输对象
///
/// 用于网络请求的账户参数
///
/// @Author: mrd_flutter_framworks
/// @Date: 2026-03-16
/// @FilePath: lib/net/open/bean/account_dto.dart

import 'package:json_annotation/json_annotation.dart';

part 'account_dto.g.dart';

/// 账户 DTO
@JsonSerializable(explicitToJson: true)
class AccountDto {
  /// 账户编码（pin 或占位符 '--'）
  String? accountCode;

  /// 账户类型
  int? accountType;

  /// 客户端操作系统（android/ios）
  String? clientOsName;

  /// 客户端版本
  String? clientVersion;

  /// 承运商编码
  String? carrierCode;

  /// 来源
  String? source;

  AccountDto({
    this.accountCode,
    this.accountType,
    this.clientOsName,
    this.clientVersion,
    this.carrierCode,
    this.source,
  });

  factory AccountDto.fromJson(Map<String, dynamic> json) => _$AccountDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDtoToJson(this);
}
