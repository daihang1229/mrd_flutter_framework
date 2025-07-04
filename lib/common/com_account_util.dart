import 'package:mrd_flutter_framworks/common/com_account_dto.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

class ComAccountUtil {
  static commonAccountDto({bool fakePin = true}) {
    return CommonAccountDto(
        accountCode: fakePin ? '--' : CommonChannel.pin,
        accountType: 2,
        clientVersion: CommonChannel.clientVersion,
        source: 'zhongduan');
  }

}
