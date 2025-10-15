///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/constant/base_config.dart
/// Description: 基础配置参数类，提供应用环境配置和判断方法
///
part of jd.mrd_flutter_frameworks;

/// BaseConfigArgs - 基础配置参数类
///
/// 提供应用的基础配置参数和环境判断方法
/// 用于区分测试、预发、正式和回归测试环境
///
/// 核心功能:
/// - 定义应用ID常量
/// - 定义环境类型常量
/// - 提供环境判断方法
///
/// 使用场景:
/// - 环境切换
/// - 条件编译
/// - 功能开关控制
class BaseConfigArgs {
  /// 环境类型常量定义
  /// - 0: 测试环境
  /// - 1: 预发环境
  /// - 2: 正式环境
  /// - 3: 回归测试环境

  /// 当前应用ID
  static int APP_ID = JDHelper_APP_ID;

  /// 京东助手应用ID
  static int JDHelper_APP_ID = 158;

  /// 司机应用ID
  static int Driver_APP_ID = 980;

  /// 测试环境类型常量
  static const int DEVELOP_MODE_TYPE_TEST = 0;

  /// 预发环境类型常量
  static const int DEVELOP_MODE_TYPE_UAT = 1;

  /// 正式环境类型常量
  static const int DEVELOP_MODE_TYPE_ONLINE = 2;

  /// 回归测试环境类型常量
  static const int DEVELOP_MODE_TYPE_RETURN_TEST = 3;

  /// 应用相册存储常量定义
  static const String albumStorageKey = "ALBUM_STORAGE_KEY";

  /// 判断是否为测试环境
  ///
  /// 返回值:
  /// - bool 当前是否为测试环境
  static bool isTest() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_TEST;
  }

  /// 判断是否为预发环境
  ///
  /// 返回值:
  /// - bool 当前是否为预发环境
  static bool isPre() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_UAT;
  }

  /// 判断是否为正式环境
  ///
  /// 返回值:
  /// - bool 当前是否为正式环境
  static bool isOnline() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_ONLINE;
  }

  /// 判断是否为回归测试环境
  ///
  /// 返回值:
  /// - bool 当前是否为回归测试环境
  static bool isReturnTest() {
    return CommonChannel.developModeType == DEVELOP_MODE_TYPE_RETURN_TEST;
  }
}
