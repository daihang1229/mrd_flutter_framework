part of jd.mrd_flutter_frameworks;

/*
   检查int类型合法性
 */
class IntUtils {
  static int checkIntEmpty(int? num) {
    if (num == null) {
      return 0;
    }
    return num;
  }
}
