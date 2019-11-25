part of jd.mrd_flutter_frameworks;

class NetWorkString{
  static const int OVERFLOW_CHAR_LIMIT = 100;
  static const String NETWORK_LOG_OVERFLOW = "网络开小差，请稍后再试";
  static String fixOverflowChar(String origin){
    if(origin!=null && origin.length >= NetWorkString.OVERFLOW_CHAR_LIMIT){
      return NetWorkString.NETWORK_LOG_OVERFLOW;
    }else{
      return origin;
    }
  }
}