///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-28 16:02:28
/// FilePath: /mrd_flutter_framworks/lib/log/logger.dart
/// Description: 日志记录工具
///
/// 提供统一的日志记录功能，支持不同级别的日志输出
/// 集成了JpatLogger，并提供了简便的全局日志函数
/// 支持将日志转发到原生平台
///
part of jd.mrd_flutter_frameworks;

/// Logger - 日志记录工具类
///
/// 封装JpatLogger，提供统一的日志记录功能
/// 支持不同级别的日志输出，并可将日志转发到原生平台
///
/// 核心功能:
/// - 初始化日志系统
/// - 提供全局日志记录器
/// - 支持线上和开发环境的日志配置
class Logger {
  /// 全局日志记录器
  ///
  /// 使用'driverapp'作为默认标签
  static JpatLogger logger = JpatLogger.getLogger(
    'driverapp',
  );

  /// 初始化日志系统
  ///
  /// 配置日志记录器的各种参数，包括是否为线上环境、日志格式等
  ///
  /// 参数:
  /// - online: bool 是否为线上环境，影响日志的输出方式
  static init({required bool online}) async {
    // print('执行了');
    PackageInfo pi = await PackageInfo.fromPlatform();
    JpatLogger.initialize(
      //app名称
      pi.appName,
      //是否禁用
      disableLog: false,
      //隐藏前后分割线
      hideFlag: false,
      //隐藏 Tag，仅打印日志
      hideTag: false,
      //是否线上环境
      online: online,
      //最长字符后换行，默认是1000
      maxLength: 1000,
      //日志的回调
      callback: LogCallback(),
    );
  }
}

/// 记录信息级别(Info)日志
///
/// 用于记录一般信息，如操作流程、状态变化等
///
/// 参数:
/// - message: dynamic 日志内容
/// - caller: dynamic 调用者（传入this，会打印runtimeType）
/// - keepList: bool 是否保持列表格式，true:按照默认样式，false:换行打印
/// - needCallInfo: bool 是否显示详细调用信息，会利用堆栈信息打出调用者和行号
/// - isCallSuper: bool 是否是super调用的，对于工具类，打印父类调用该行才有意义
void logI(
  message, {
  caller,
  bool keepList = false,
  bool needCallInfo = false,
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: true,
    d: false,
    e: false,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

/// 记录调试级别(Debug)日志
///
/// 用于记录调试信息，如函数调用、变量值等
///
/// 参数:
/// - message: dynamic 日志内容
/// - caller: dynamic 调用者（传入this，会打印runtimeType）
/// - keepList: bool 是否保持列表格式，true:按照默认样式，false:换行打印
/// - needCallInfo: bool 是否显示详细调用信息，会利用堆栈信息打出调用者和行号
/// - isCallSuper: bool 是否是super调用的，对于工具类，打印父类调用该行才有意义
void logD(
  message, {
  caller,
  bool keepList = false,
  bool needCallInfo = false,
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: true,
    e: false,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

/// 记录详细级别(Verbose)日志
///
/// 用于记录详细信息，通常包含大量数据或频繁输出的内容
///
/// 参数:
/// - message: dynamic 日志内容
/// - caller: dynamic 调用者（传入this，会打印runtimeType）
/// - keepList: bool 是否保持列表格式，true:按照默认样式，false:换行打印
/// - needCallInfo: bool 是否显示详细调用信息，会利用堆栈信息打出调用者和行号
/// - isCallSuper: bool 是否是super调用的，对于工具类，打印父类调用该行才有意义
void logV(
  message, {
  caller,
  bool keepList = false,
  bool needCallInfo = false,
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: false,
    w: false,
    v: true,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

/// 记录警告级别(Warning)日志
///
/// 用于记录警告信息，如潜在问题、不推荐的用法等
///
/// 参数:
/// - message: dynamic 日志内容
/// - caller: dynamic 调用者（传入this，会打印runtimeType）
/// - keepList: bool 是否保持列表格式，true:按照默认样式，false:换行打印
/// - needCallInfo: bool 是否显示详细调用信息，会利用堆栈信息打出调用者和行号
/// - isCallSuper: bool 是否是super调用的，对于工具类，打印父类调用该行才有意义
void logW(
  message, {
  caller,
  bool keepList = false,
  bool needCallInfo = false,
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: false,
    w: true,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

/// 记录错误级别(Error)日志
///
/// 用于记录错误信息，如异常、失败操作等
/// 默认会显示详细调用信息，便于定位错误
///
/// 参数:
/// - message: dynamic 日志内容
/// - caller: dynamic 调用者（传入this，会打印runtimeType）
/// - keepList: bool 是否保持列表格式，true:按照默认样式，false:换行打印
/// - needCallInfo: bool 是否显示详细调用信息，默认为true，会利用堆栈信息打出调用者和行号
/// - isCallSuper: bool 是否是super调用的，对于工具类，打印父类调用该行才有意义
void logE(
  message, {
  caller,
  bool keepList = false,
  bool needCallInfo = true,
  bool isCallSuper = false,
}) {
  //是否是super调用的，比如某些工具类，要打印父类调用该行才有意义
  Logger.logger.log(
    message,
    caller: caller,
    i: false,
    d: false,
    e: true,
    w: false,
    v: false,
    keepList: keepList,
    needCallInfo: needCallInfo,
    isCallSuper: isCallSuper,
  );
}

/// LogCallback - 日志回调实现类
///
/// 实现JpatLogCallback接口，将日志转发到原生平台
/// 通过CommonChannel调用原生方法，将不同级别的日志发送到原生平台处理
///
/// 核心功能:
/// - 将Flutter日志转发到原生平台
/// - 支持不同级别的日志转发
/// - 统一日志格式和处理方式
class LogCallback implements JpatLogCallback {
  /// 转发调试级别(Debug)日志到原生平台
  ///
  /// 参数:
  /// - message: String 日志内容
  /// - appTag: String 应用标签
  /// - moduleTag: String 模块标签
  /// - args: Map? 附加参数
  @override
  void logD(String message, String appTag, String moduleTag, {Map? args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod(
        'logXDebug', <String, String>{"tag": appTag, "msg": message});
  }

  /// 转发错误级别(Error)日志到原生平台
  ///
  /// 参数:
  /// - message: String 日志内容
  /// - appTag: String 应用标签
  /// - moduleTag: String 模块标签
  /// - args: Map? 附加参数
  @override
  void logE(String message, String appTag, String moduleTag, {Map? args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod(
        'logXError', <String, String>{"tag": appTag, "msg": message});
  }

  /// 转发信息级别(Info)日志到原生平台
  ///
  /// 参数:
  /// - message: String 日志内容
  /// - appTag: String 应用标签
  /// - moduleTag: String 模块标签
  /// - args: Map? 附加参数
  @override
  void logI(String message, String appTag, String moduleTag, {Map? args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod(
        'logXInfo', <String, String>{"tag": appTag, "msg": message});
  }

  /// 转发详细级别(Verbose)日志到原生平台
  ///
  /// 参数:
  /// - message: String 日志内容
  /// - appTag: String 应用标签
  /// - moduleTag: String 模块标签
  /// - args: Map? 附加参数
  @override
  void logV(String message, String appTag, String moduleTag, {Map? args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod(
        'logXVerbose', <String, String>{"tag": appTag, "msg": message});
  }

  /// 转发警告级别(Warning)日志到原生平台
  ///
  /// 参数:
  /// - message: String 日志内容
  /// - appTag: String 应用标签
  /// - moduleTag: String 模块标签
  /// - args: Map? 附加参数
  @override
  void logW(String message, String appTag, String moduleTag, {Map? args}) {
    CommonChannel.COMMON_CHANNEL.invokeMethod(
        'logXWarn', <String, String>{"tag": appTag, "msg": message});
  }
}
