///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:49:53
/// FilePath: /mrd_flutter_framworks/lib/util/string_utils.dart
/// Description:
///
///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:49:53
/// FilePath: /mrd_flutter_framworks/lib/util/string_utils.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class StringUtils {
  /*
     检查字符串是否为null，为null返回空字符串，防止空指针
   */
  static String checkStringEmpty(String? s) {
    return s.getNotNull;
  }

  ///大陆手机号码11位数，匹配格式：前三位固定格式+后8位任意数
  /// 此方法中前三位格式有：
  /// 13+任意数 * 15+除4的任意数 * 18+除1和4的任意数 * 17+除9的任意数 * 147
  static bool isChinaPhoneLegal(String str) {
    return new RegExp('^((13[0-9])|(15[^4])|(166)|(17[0-8])|(18[0-9])|(19[8-9])|(147,145))\\d{8}\$').hasMatch(str);
  }
}
