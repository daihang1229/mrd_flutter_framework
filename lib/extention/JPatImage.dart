part of jd.mrd_flutter_frameworks;

class JPatImage {
  static String filesPath = "";

  static Widget loadImageFromFileOrResource(
    String name, {
    Key key,
    AssetBundle bundle,
    ImageFrameBuilder frameBuilder,
    ImageErrorWidgetBuilder errorBuilder,
    String semanticLabel,
    bool excludeFromSemantics = false,
    double scale,
    double width,
    double height,
    Color color,
    BlendMode colorBlendMode,
    BoxFit fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String package,
    FilterQuality filterQuality = FilterQuality.low,
    int cacheWidth,
    int cacheHeight,
  }) {
    Widget widget;
    //只有Android 加此判断
    if (Platform.isIOS) {
      widget = Image.asset(name,
          key: key,
          bundle: bundle,
          frameBuilder: frameBuilder,
          errorBuilder: errorBuilder,
          semanticLabel: semanticLabel,
          excludeFromSemantics: excludeFromSemantics,
          scale: scale,
          width: width,
          height: height,
          color: color,
          colorBlendMode: colorBlendMode,
          fit: fit,
          alignment: alignment,
          repeat: repeat,
          centerSlice: centerSlice,
          matchTextDirection: matchTextDirection,
          gaplessPlayback: gaplessPlayback,
          isAntiAlias: isAntiAlias,
          package: package,
          filterQuality: filterQuality,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight);
      return widget;
    }
    if (filesPath == null || filesPath.isEmpty) {
      filesPath = CommonChannel.filesPath;
    }
    File file = File(filesPath + '/' + name + ".png");
    //是否存在
    file.exists().then((isExist) => {
          if (isExist)
            {
              widget = Image.file(file,
                  key: key,
                  frameBuilder: frameBuilder,
                  errorBuilder: errorBuilder,
                  semanticLabel: semanticLabel,
                  excludeFromSemantics: excludeFromSemantics,
                  scale: scale,
                  width: width,
                  height: height,
                  color: color,
                  colorBlendMode: colorBlendMode,
                  fit: fit,
                  alignment: alignment,
                  repeat: repeat,
                  centerSlice: centerSlice,
                  matchTextDirection: matchTextDirection,
                  gaplessPlayback: gaplessPlayback,
                  isAntiAlias: isAntiAlias,
                  package: package,
                  filterQuality: filterQuality,
                  cacheWidth: cacheWidth,
                  cacheHeight: cacheHeight)
            }
          else
            {
              widget = Image.asset(name,
                  key: key,
                  bundle: bundle,
                  frameBuilder: frameBuilder,
                  errorBuilder: errorBuilder,
                  semanticLabel: semanticLabel,
                  excludeFromSemantics: excludeFromSemantics,
                  scale: scale,
                  width: width,
                  height: height,
                  color: color,
                  colorBlendMode: colorBlendMode,
                  fit: fit,
                  alignment: alignment,
                  repeat: repeat,
                  centerSlice: centerSlice,
                  matchTextDirection: matchTextDirection,
                  gaplessPlayback: gaplessPlayback,
                  isAntiAlias: isAntiAlias,
                  package: package,
                  filterQuality: filterQuality,
                  cacheWidth: cacheWidth,
                  cacheHeight: cacheHeight)
            }
        });
    return widget;
  }
}
