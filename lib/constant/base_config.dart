part of jd.mrd_flutter_frameworks;

class ConfigArgs{
  static const int APP_ID = 980;

  static bool get logSwitch => isTest(); //日志开关

  static bool isTest() {
    return CommonChannel.developModeType == 0;
  }

}