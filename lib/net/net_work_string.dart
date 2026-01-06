///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/net_work_string.dart
/// Description: 网络请求字符串工具类
///
/// 提供网络请求相关的字符串常量和工具方法
/// 主要用于处理网络请求中的字符串溢出问题
///
part of jd.mrd_flutter_frameworks;

/// NetWorkString - 网络请求字符串工具类
///
/// 提供网络请求相关的字符串常量和工具方法
/// 用于处理网络请求中的字符串溢出问题
///
/// 核心功能:
/// - 定义字符串溢出限制
/// - 提供字符串溢出处理方法
///
/// 使用场景:
/// - 网络请求错误消息处理
/// - 日志输出长度控制
class NetWorkString {
  /// 字符串溢出限制
  ///
  /// 超过此长度的字符串将被视为溢出
  static const int OVERFLOW_CHAR_LIMIT = 300;

  /// 网络日志溢出提示文本
  ///
  /// 当字符串溢出时显示的提示文本
  static const String NETWORK_LOG_OVERFLOW = JDConstants.frame_wrong_data_text;

  /// 处理字符串溢出
  ///
  /// 检查字符串长度，如果超过溢出限制，则返回溢出提示文本
  ///
  /// 参数:
  /// - origin: String 原始字符串
  ///
  /// 返回值:
  /// - String 处理后的字符串
  static String fixOverflowChar(String origin) {
    if (origin.length >= NetWorkString.OVERFLOW_CHAR_LIMIT) {
      /// 截取origin字符串头部150字符，再截取尾部150字符，并拼接两个字符串
      String prefixStr = origin.substring(0, (NetWorkString.OVERFLOW_CHAR_LIMIT / 2) as int);
      String suffixStr = origin.substring((origin.length - NetWorkString.OVERFLOW_CHAR_LIMIT / 2) as int, origin.length);
      return prefixStr + '...' + suffixStr;
    } else {
      return origin;
    }
  }
}
