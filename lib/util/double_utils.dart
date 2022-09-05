part of jd.mrd_flutter_frameworks;

/*
   检查int类型合法性
 */
class DoubleUtils {
  static double checkDoubleEmpty(double? num) {
    if (num == null) {
      return 0.00;
    }
    return num;
  }
}
