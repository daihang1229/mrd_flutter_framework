part of jd.mrd_flutter_frameworks;

class JPatImage {
  static String filesPath = "";

  static Widget loadImageFromFileOrResource(
      String name, {
        double width = 0.0,
        double height = 0.0,
        bool excludeFromSemantics = false,
        AlignmentGeometry alignment = Alignment.center,
        ImageRepeat repeat = ImageRepeat.noRepeat,
        bool matchTextDirection = false,
        bool gaplessPlayback = false,
        bool isAntiAlias = false,
        BoxFit fit,
        String package = "individual_driver",
        FilterQuality filterQuality = FilterQuality.low,
      }) {
    //只有Android 加此判断
    if (Platform.isIOS) {
      if (width == null || width == 0 || height == null || height == 0) {
        if (fit == null) {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              package: package,
              filterQuality: filterQuality);
        } else {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              package: package,
              filterQuality: filterQuality);
        }
      } else {
        if (fit == null) {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              package: package,
              filterQuality: filterQuality);
        } else {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              package: package,
              filterQuality: filterQuality);
        }
      }
    }
    if (filesPath == null || filesPath.isEmpty) {
      filesPath = CommonChannel.filesPath;
    }
    File file = File(filesPath + '/flutterCare/recourse/' + name);
    //是否存在
    bool isExist = file.existsSync();
    if (isExist) {
      if (width == null || width == 0 || height == null || height == 0) {
        if (fit == null) {
          return Image.file(file,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              filterQuality: filterQuality);
        } else {
          return Image.file(file,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              filterQuality: filterQuality);
        }
      } else {
        if (fit == null) {
          return Image.file(file,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              filterQuality: filterQuality);
        } else {
          return Image.file(file,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              filterQuality: filterQuality);
        }
      }
    } else {
      if (width == null || width == 0 || height == null || height == 0) {
        if (fit == null) {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              package: package,
              filterQuality: filterQuality);
        } else {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              package: package,
              filterQuality: filterQuality);
        }
      } else {
        if (fit == null) {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              package: package,
              filterQuality: filterQuality);
        } else {
          return Image.asset(name,
              excludeFromSemantics: excludeFromSemantics,
              width: width,
              height: height,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              gaplessPlayback: gaplessPlayback,
              isAntiAlias: isAntiAlias,
              fit: fit,
              package: package,
              filterQuality: filterQuality);
        }
      }
    }
  }
}
