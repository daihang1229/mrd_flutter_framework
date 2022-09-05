part of jd.mrd_flutter_frameworks;

class JDBase64Util {
  ///
  /// description: 生成随机数
  ///
  static String randomBit(int len) {
    String scope = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'; //首位
    String result = '';
    for (int i = 0; i < len; i++) {
      result = result + scope[Random().nextInt(scope.length)];
    }
    return result;
  }

  /*
  * Base64加密
  */
  static String encodeBase64(String data) {
    var content = utf8.encode(data);
    var digest = base64Encode(content);
    return digest;
  }

  /*
  * Base64解密
  */
  static String decodeBase64(String data) {
    return utf8.decode(base64Decode(data));
  }
}
