import 'package:mrd_flutter_framworks/common/com_account_dto.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

class AccountUtil {
  static commonAccountDto() {
    return CommonAccountDto(
        accountCode: CommonChannel.pin,
        accountType: 2,
        clientVersion: CommonChannel.clientVersion,
        source: 'zhongduan');
  }

  static normalAccountDto() {
    return CommonAccountDto(
        accountCode: '--',
        accountType: 2,
        clientVersion: CommonChannel.clientVersion,
        source: 'zhongduan');
  }
}
