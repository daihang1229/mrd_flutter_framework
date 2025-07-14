///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/duration_utils.dart
/// Description: 延时工具类，提供延时执行功能
///
part of '../mrd_flutter_framworks.dart';

/// DurationUtil - 延时工具类
///
/// 提供延时执行功能，用于在指定时间后执行回调函数
/// 基于Dart的Stream实现，提供简洁的API
///
/// 核心功能:
/// - 延时执行回调函数
/// - 可自定义延时时间
///
/// 使用场景:
/// - UI动画延迟
/// - 防抖操作
/// - 定时刷新
/// - 延迟加载
class DurationUtil {
  /// 延时执行方法
  ///
  /// 在指定的毫秒数后执行回调函数
  ///
  /// 参数:
  /// - callback: VoidCallback 延时后要执行的回调函数
  /// - milliseconds: int 延时时间，单位为毫秒，默认为300毫秒
  ///
  /// 使用示例:
  /// ```dart
  /// DurationUtil.duration(() {
  ///   print('延时300毫秒后执行');
  /// });
  ///
  /// DurationUtil.duration(() {
  ///   print('延时1秒后执行');
  /// }, milliseconds: 1000);
  /// ```
  static duration(VoidCallback callback, {int milliseconds = 300}) {
    Stream.value(1).delay(Duration(milliseconds: milliseconds)).listen((_) {
      callback();
    });
  }
}
