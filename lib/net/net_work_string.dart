part of jd.mrd_flutter_frameworks;

class NetWorkString {
  static const int OVERFLOW_CHAR_LIMIT = 150;
  static const String NETWORK_LOG_OVERFLOW = JDConstants.frame_wrong_data_text;
  static const List<String> hosts = ["http", "tms", "com.jd", "tfc", "jsf", "ops", "workbench"];

  static String fixOverflowChar(String origin) {
    bool flag = false;
    for (String host in hosts) {
      if (origin.contains(host)) {
        flag = true;
        break;
      }
    }

    if (flag) {
      return NetWorkString.NETWORK_LOG_OVERFLOW;
    } else {
      return origin;
    }
  }
}
