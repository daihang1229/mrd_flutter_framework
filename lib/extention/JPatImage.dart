part of jd.mrd_flutter_frameworks;

class JPatImage {
  static String filesPath = "";

  static Widget loadImageFromFileOrResource(
    String name, {
    double width,
    double height,
    AlignmentGeometry alignment = Alignment.center,
    BoxFit fit,
    String package = "individual_driver",
  }) {
    //只有Android 加此判断
    if (Platform.isIOS) {
      return Image.asset(name, width: width, height: height, alignment: alignment, fit: fit, package: package);
    }
    if (filesPath == null || filesPath.isEmpty) {
      filesPath = CommonChannel.filesPath;
    }
    File file = File(filesPath + '/flutterCare/' + name);
    //是否存在
    if (file.existsSync()) {
      if ((width == null && height == null) || (width == 0.0 && height == 0.0)) {
        print("进到判断里了。。。");
        fit = BoxFit.contain;
      }
      return Image.file(
        file,
        width: width,
        height: height,
        alignment: alignment,
        fit: fit,
      );
    } else {
      return Image.asset(
        name,
        width: width,
        height: height,
        alignment: alignment,
        fit: fit,
        package: package,
      );
    }
  }
}
