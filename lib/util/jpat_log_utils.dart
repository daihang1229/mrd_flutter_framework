///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/jpat_log_utils.dart
/// Description: 日志记录工具类，提供多级别的日志记录功能
///
part of '../mrd_flutter_framworks.dart';

/// JPatLogUtils - 日志记录工具类
///
/// 提供多级别的日志记录功能，支持线上和线下环境的不同日志处理方式。
/// 线上环境通过原生通道将日志发送到原生平台，线下环境直接使用print输出。
///
/// 核心功能：
/// - 支持5种日志级别：info、debug、verbose、warn、error
/// - 自动区分线上线下环境
/// - 支持自定义标签(tag)
/// - 与原生平台日志系统集成
///
/// 使用示例：
/// ```dart
/// // 信息级别日志
/// JPatLogUtils.i('这是一条信息日志');
///
/// // 错误级别日志，自定义标签
/// JPatLogUtils.e('发生错误', tag: 'network');
/// ```
class JPatLogUtils {
  /// 私有构造函数，防止实例化
  JPatLogUtils._();

  /// 记录信息级别(Info)日志
  ///
  /// 用于记录一般信息，如操作流程、状态变化等
  ///
  /// 参数:
  /// - msg: String 日志内容
  /// - tag: String 日志标签，默认为"driverapp"
  static void i(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXInfo', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  /// 记录调试级别(Debug)日志
  ///
  /// 用于记录调试信息，如函数调用、变量值等
  ///
  /// 参数:
  /// - msg: String 日志内容
  /// - tag: String 日志标签，默认为"driverapp"
  static void d(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXDebug', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  /// 记录详细级别(Verbose)日志
  ///
  /// 用于记录详细信息，通常包含大量数据或频繁输出的内容
  ///
  /// 参数:
  /// - msg: String 日志内容
  /// - tag: String 日志标签，默认为"driverapp"
  static void v(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL.invokeMethod(
          'logXVerbose', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  /// 记录警告级别(Warning)日志
  ///
  /// 用于记录警告信息，如潜在问题、不推荐的用法等
  ///
  /// 参数:
  /// - msg: String 日志内容
  /// - tag: String 日志标签，默认为"driverapp"
  static void w(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXWarn', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }

  /// 记录错误级别(Error)日志
  ///
  /// 用于记录错误信息，如异常、失败操作等
  ///
  /// 参数:
  /// - msg: String 日志内容
  /// - tag: String 日志标签，默认为"driverapp"
  static void e(String msg, {String tag = "driverapp"}) {
    if (BaseConfigArgs.isOnline()) {
      CommonChannel.COMMON_CHANNEL
          .invokeMethod('logXError', <String, String>{"tag": tag, "msg": msg});
    } else {
      print(msg);
    }
  }
}
