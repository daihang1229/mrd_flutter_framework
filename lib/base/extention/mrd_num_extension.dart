///
/// Author: liyanjun43@jd.com
/// Date: 2021-04-25 10:53:09
/// FilePath: /jpat_flutter_framworks/lib/extention/jpat_num_extension.dart
/// Description: 
///
part of jd.jpat_flutter_framworks;

extension JpatNumUIExtension<T extends num> on T {
  
  /// 将物理像素转换为逻辑像素
  double get physicalPixel => this / ui.window.scale;
}

/// 借用自 Jeremiah Ogbomo 的 time 代码包。
///
/// https://pub.flutter-io.cn/packages/time。
extension JpatNumDurationExtension<T extends num> on T {
  /// 以星期为单位构建 [Duration]
  Duration get weeks => days * JpatDurationExtension.daysPerWeek;
  /// 以天为单位构建 [Duration]
  Duration get days => milliseconds * Duration.millisecondsPerDay;
  /// 以小时为单位构建 [Duration]
  Duration get hours => milliseconds * Duration.millisecondsPerHour;
  /// 以分钟为单位构建 [Duration]
  Duration get minutes => milliseconds * Duration.millisecondsPerMinute;
  /// 以秒为单位构建 [Duration]
  Duration get seconds => milliseconds * Duration.millisecondsPerSecond;
  /// 以毫秒为单位构建 [Duration]
  Duration get milliseconds => Duration(microseconds: (this * Duration.microsecondsPerMillisecond).toInt());
  /// 以微秒为单位构建 [Duration]
  Duration get microseconds => milliseconds ~/ Duration.microsecondsPerMillisecond;
  /// 以纳秒为单位构建 [Duration]
  Duration get nanoseconds => microseconds ~/ JpatDurationExtension.nanosecondsPerMicrosecond;
}

extension JpatNumCompareExtension<T extends num> on T {
  /// 是否等于指定数值，精度为 [precisionErrorTolerance]
  bool isEqual(num other) => (this - other).abs() <= precisionErrorTolerance;
  /// 是否小于指定数值，精度为 [precisionErrorTolerance]
  bool isLessThan(num other) => this.isEqual(other) ? false : this < other;
  /// 是否大于指定数值，精度为 [precisionErrorTolerance]
  bool isGreaterThan(num other) => this.isEqual(other) ? false : this > other;
  /// 是否小于或等于指定数值，精度为 [precisionErrorTolerance]
  bool isLessThenOrEqual(num other) => this < other || this.isEqual(other);
  /// 是否大于或等于指定数值，精度为 [precisionErrorTolerance]
  bool isGreaterThenOrEqual(num other) => this > other || this.isEqual(other);
}