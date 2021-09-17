///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/duration_util.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class DurationUtil {
  static duration(VoidCallback callback, {int milliseconds = 300}) {
    Stream.value(1).delay(new Duration(milliseconds: milliseconds)).listen((_) {
      callback();
    });
  }
}
