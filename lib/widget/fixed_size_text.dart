part of jd.mrd_flutter_frameworks;

/// 适配系统字体调大后问题，系统字体变大后，使用些widget字的大小不会产生变化
class FixedSizeText extends Text {
  const FixedSizeText(
    super.data, {
    super.key,
    super.style,
    super.strutStyle,
    super.textAlign,
    super.textDirection,
    super.locale,
    super.softWrap,
    super.overflow,
    double super.textScaleFactor = 1,
    super.maxLines,
    super.semanticsLabel,
  });
}
