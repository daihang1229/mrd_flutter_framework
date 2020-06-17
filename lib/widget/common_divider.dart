part of jd.mrd_flutter_frameworks;

class CommonDivider {
  ///
  /// 通用 divider
  static Widget makeDivider(
      {
        double height = 0.5,
        Color color = const Color(0xffD9D9D9)}) {
    return Container(
        height: height,
        decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: color));
  }
}
