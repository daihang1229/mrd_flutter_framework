///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/ToastUtils.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;

class ToastUtils {
  static openToast(String? content) async {
    if (content == null) {
      return;
    }
    logD(content, needCallInfo: false);
    BotToast.showText(text: content); //popup a text toast;
  }
}

