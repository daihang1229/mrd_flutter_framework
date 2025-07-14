///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/jd_base64_utils.dart
/// Description: Base64编解码工具类，提供Base64编码解码和随机字符串生成功能
///
part of '../mrd_flutter_framworks.dart';

/// JDBase64Util - Base64编解码工具类
///
/// 提供Base64编码解码和随机字符串生成功能
/// 用于数据加密、解密和生成随机标识符
///
/// 核心功能:
/// - 生成指定长度的随机字符串
/// - Base64编码
/// - Base64解码
///
/// 使用场景:
/// - 数据加密传输
/// - 生成随机标识符
/// - 处理需要Base64编码的数据
class JDBase64Util {
  /// 生成随机字符串
  ///
  /// 根据指定长度生成包含数字和字母的随机字符串
  ///
  /// 参数:
  /// - len: int 随机字符串的长度
  ///
  /// 返回值:
  /// - String 生成的随机字符串
  ///
  /// 使用示例:
  /// ```dart
  /// String randomStr = JDBase64Util.randomBit(8); // 生成8位随机字符串
  /// ```
  static String randomBit(int len) {
    String scope =
        '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'; //首位
    String result = '';
    for (int i = 0; i < len; i++) {
      result = result + scope[Random().nextInt(scope.length)];
    }
    return result;
  }

  /// Base64编码
  ///
  /// 将字符串进行Base64编码
  ///
  /// 参数:
  /// - data: String 需要编码的字符串
  ///
  /// 返回值:
  /// - String Base64编码后的字符串
  ///
  /// 使用示例:
  /// ```dart
  /// String encoded = JDBase64Util.encodeBase64('Hello World');
  /// ```
  static String encodeBase64(String data) {
    var content = utf8.encode(data);
    var digest = base64Encode(content);
    return digest;
  }

  /// Base64解码
  ///
  /// 将Base64编码的字符串解码为原始字符串
  ///
  /// 参数:
  /// - data: String Base64编码的字符串
  ///
  /// 返回值:
  /// - String 解码后的原始字符串
  ///
  /// 使用示例:
  /// ```dart
  /// String decoded = JDBase64Util.decodeBase64(encodedString);
  /// ```
  static String decodeBase64(String data) {
    return utf8.decode(base64Decode(data));
  }
}
