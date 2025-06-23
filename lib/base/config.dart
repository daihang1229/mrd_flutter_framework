///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:29:07
/// FilePath: /mrd_flutter_framworks/lib/base/config.dart
/// Description: 框架基础配置文件，提供全局配置常量和导航键
///

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

export 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';

/// 全局导航键
///
/// 用于在不需要context的情况下进行导航操作
/// 在整个应用中共享同一个导航状态
///
/// 使用示例:
/// ```dart
/// Navigator.of(comNavigatorKey.currentContext!).push(...);
/// ```
GlobalKey<NavigatorState> comNavigatorKey = GlobalKey();

/// 框架全局配置类
///
/// 提供应用级别的配置常量，用于控制应用行为和特性
/// 包含调试模式标志、环境标识等全局配置项
class Config {
  /// 调试模式标志
  ///
  /// 根据Flutter的编译模式自动设置
  /// - 在Debug/Profile模式下为true
  /// - 在Release模式下为false
  static const DEBUG = !kReleaseMode;

  /// 标识当前运行环境为Flutter
  ///
  /// 用于区分原生环境和Flutter环境
  static const IS_FLUTTER = true;

  /// 框架包名
  ///
  /// 用于资源引用和标识
  static const PACKAGE_MRD = "mrd_flutter_framworks";
}
