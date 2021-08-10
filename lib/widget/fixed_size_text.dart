part of jd.mrd_flutter_frameworks;

/**
 * 适配系统字体调大后问题，系统字体变大后，使用些widget字的大小不会产生变化
 */
class FixedSizeText extends Text {
  const FixedSizeText(
    String data, {
    Key? key,
    TextStyle? style,
    StrutStyle? strutStyle,
    TextAlign? textAlign,
    TextDirection? textDirection,
    Locale? locale,
    bool? softWrap,
    TextOverflow? overflow,
    double textScaleFactor = 1,
    int? maxLines,
    String? semanticsLabel,
  }) : super(data,
            key: key,
            style: style,
            strutStyle: strutStyle,
            textAlign: textAlign,
            textDirection: textDirection,
            locale: locale,
            softWrap: softWrap,
            overflow: overflow,
            textScaleFactor: textScaleFactor,
            maxLines: maxLines,
            semanticsLabel: semanticsLabel);
}
