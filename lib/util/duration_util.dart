part of jd.mrd_flutter_frameworks;

class DurationUtil {
  static duration(VoidCallback callback,{int milliseconds = 300}) {
    Stream.value(1).delay(new Duration(milliseconds:milliseconds)).listen((_) {
      if (callback != null) {
        callback();
      }
    });
  }
}
