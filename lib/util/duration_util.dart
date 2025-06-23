part of jd.mrd_flutter_frameworks;

/// DurationUtil - 延时执行工具类
///
/// 提供基于Stream的延时执行功能，用于在指定时间后执行回调函数。
/// 主要应用于需要延迟执行的场景，如防抖动、动画延迟、定时刷新等。
///
/// 核心功能：
/// - 延时执行回调函数
/// - 可自定义延时时间
///
/// 使用示例：
/// ```dart
/// DurationUtil.duration(() {
///   print('这段代码将在300毫秒后执行');
/// });
///
/// // 自定义延时时间
/// DurationUtil.duration(() {
///   print('这段代码将在1秒后执行');
/// }, milliseconds: 1000);
/// ```
class DurationUtil {
  /// 延时执行指定回调函数
  ///
  /// 基于Stream.delay实现的延时执行机制，在指定时间后执行回调函数
  ///
  /// 参数:
  /// - callback: VoidCallback 需要延时执行的回调函数
  /// - milliseconds: int 延时时间，单位为毫秒，默认为300毫秒
  static duration(VoidCallback callback, {int milliseconds = 300}) {
    Stream.value(1).delay(Duration(milliseconds: milliseconds)).listen((_) {
      callback();
    });
  }
}
