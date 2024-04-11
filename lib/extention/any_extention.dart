import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';

typedef LetFunction = void Function(dynamic it);

extension NullSafe on Object {
  void let(LetFunction function) {
    function(this);
  }

  void handleRequestException() {
    if (this is ResponseError) {
      Toast.showToast((this as ResponseError).message);
    } else {
      Toast.showToast('网络请求失败，请检查网络后重试');
    }
  }
}
