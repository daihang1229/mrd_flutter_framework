part of jd.mrd_flutter_frameworks;

/// JDBase64Util - Base64编解码和随机字符串生成工具类
///
/// 提供Base64编解码功能和随机字符串生成功能。
/// 主要用于数据加密解密、生成随机标识符等场景。
///
/// 核心功能：
/// - 生成指定长度的随机字符串
/// - Base64编码（加密）
/// - Base64解码（解密）
///
/// 使用示例：
/// ```dart
/// // 生成10位随机字符串
/// String random = JDBase64Util.randomBit(10);
///
/// // Base64编码
/// String encoded = JDBase64Util.encodeBase64("Hello World");
///
/// // Base64解码
/// String decoded = JDBase64Util.decodeBase64(encoded);
/// ```
class JDBase64Util {
  /// 生成指定长度的随机字符串
  ///
  /// 从数字、大小写字母组成的字符集中随机选择字符，生成指定长度的随机字符串
  ///
  /// 参数:
  /// - len: int 需要生成的随机字符串长度
  ///
  /// 返回值:
  /// - String 生成的随机字符串
  static String randomBit(int len) {
    String scope =
        '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'; // 字符集
    String result = '';
    for (int i = 0; i < len; i++) {
      result = result + scope[Random().nextInt(scope.length)];
    }
    return result;
  }

  /// Base64编码（加密）
  ///
  /// 将字符串转换为UTF-8编码后进行Base64编码
  ///
  /// 参数:
  /// - data: String 需要编码的原始字符串
  ///
  /// 返回值:
  /// - String Base64编码后的字符串
  static String encodeBase64(String data) {
    var content = utf8.encode(data);
    var digest = base64Encode(content);
    return digest;
  }

  /// Base64解码（解密）
  ///
  /// 将Base64编码的字符串解码为原始字符串
  ///
  /// 参数:
  /// - data: String Base64编码的字符串
  ///
  /// 返回值:
  /// - String 解码后的原始字符串
  ///
  /// 异常:
  /// - FormatException 如果输入的不是有效的Base64编码字符串
  static String decodeBase64(String data) {
    return utf8.decode(base64Decode(data));
  }
}
