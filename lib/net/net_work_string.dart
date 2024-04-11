part of jd.mrd_flutter_frameworks;

class NetWorkString {
  static const int OVERFLOW_CHAR_LIMIT = 150;
  static const String NETWORK_LOG_OVERFLOW = JDConstants.frame_wrong_data_text;

  static String fixOverflowChar(String origin) {
    if (origin.length >= NetWorkString.OVERFLOW_CHAR_LIMIT) {
      return NetWorkString.NETWORK_LOG_OVERFLOW;
    } else {
      return origin;
    }
  }
}
