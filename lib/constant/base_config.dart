part of jd.mrd_flutter_frameworks;

class BaseConfigArgs {
  //标准字体
  static const double TEXT_SCALE_STANDARD = 1.0;

  //大字体
  static const double TEXT_SCALE_LARGE = 2.0;

  //    //0 测试  1 预发  2正式
  static const int APP_ID = 980;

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
