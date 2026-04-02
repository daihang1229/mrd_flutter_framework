import 'package:mrd_flutter_framworks/common/com_account_dto.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// 账户工具类
///
/// 提供获取通用账户信息的静态方法
class ComAccountUtil {
  /// 获取通用账户DTO
  ///
  /// [fakePin] 是否使用假PIN，默认为true
  ///
  /// returns: [CommonAccountDto] 账户信息
  static CommonAccountDto commonAccountDto({bool fakePin = true}) {
    return CommonAccountDto(
      accountCode: fakePin ? '--' : CommonChannel.pin,
      accountType: 2,
      clientVersion: CommonChannel.clientVersion,
      source: 'zhongduan',
    );
  }
}
