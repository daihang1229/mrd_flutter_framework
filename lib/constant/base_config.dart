part of jd.mrd_flutter_frameworks;

class BaseConfigArgs {
  //    //0 测试  1 预发  2正式
  static const int APP_ID = 158;

  static bool isTest() {
    return CommonChannel.developModeType == 0;
  }

  static bool isPre() {
    return CommonChannel.developModeType == 1;
  }

  static bool isOnline() {
    return CommonChannel.developModeType == 2;
  }
}
