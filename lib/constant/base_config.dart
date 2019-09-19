part of jd.mrd_flutter_frameworks;

class BaseConfigArgs{
  static const int APP_ID = 980;
  static bool isTest() {
    return CommonChannel.developModeType == 0;
//    return true;
  }

}