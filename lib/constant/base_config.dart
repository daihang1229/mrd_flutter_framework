part of jd.mrd_flutter_frameworks;

class BaseConfigArgs {
  //0 测试  1 预发  2正式  3 回归测试
  static int APP_ID = JDHelper_APP_ID;
  static int JDHelper_APP_ID = 158;
  static int Driver_APP_ID = 980;
  static const int DEVELOP_MODE_TYPE_TEST = 0;
  static const int DEVELOP_MODE_TYPE_UAT = 1;
  static const int DEVELOP_MODE_TYPE_ONLINE = 2;
  static const int DEVELOP_MODE_TYPE_RETURN_TEST = 3;

  static bool isTest() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_TEST;
  }

  static bool isPre() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_UAT;
  }

  static bool isOnline() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_ONLINE;
  }

  static bool isReturnTest() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_RETURN_TEST;
  }
}
