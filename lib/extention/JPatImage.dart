part of jd.mrd_flutter_frameworks;

class JPatImage {
  static String filesPath = '';

  static Widget loadImageFromFileOrResource(
    String name, {
    double? width,
    double? height,
    AlignmentGeometry alignment = Alignment.center,
    BoxFit? fit,
    String package = "jdhelp_app",
  }) {
    //只有Android 加此判断
    if (Platform.isIOS) {
      return Image.asset(name, width: width, height: height, alignment: alignment, fit: fit, package: package);
    }
    if (filesPath.isEmpty) {
      filesPath = StringUtils.checkStringEmpty(CommonChannel.filesPath);
    }
    File file = File(filesPath + '/flutterCare/' + name);
    //是否存在
    if (file.existsSync()) {
      if ((width == null && height == null) || (width == 0.0 && height == 0.0)) {
        return AsperctRaioImage.file(
          file,
          filebBuilder: (context, snapshot, file) {
            Image? image = snapshot.data as material.Image?;
            if (image == null) {
              return Container();
            }
            return Image.file(
              file,
              width: image.width! / 2,
              height: image.height! / 2,
              alignment: alignment,
              fit: fit,
            );
          },
        );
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

  //加载assetImage
  static ImageProvider loadAssetImageFromFileOrResource(
    String name, {
    String package = "individual_driver",
  }) {
    //只有Android 加此判断
    if (Platform.isIOS) {
      return AssetImage(name, package: package);
    }
    if (filesPath.isEmpty) {
      filesPath = StringUtils.checkStringEmpty(CommonChannel.filesPath);
    }
    File file = File(filesPath + '/flutterCare/' + name);
    //是否存在
    if (file.existsSync()) {
      return FileImage(file);
    } else {
      return AssetImage(name, package: package);
    }
  }
}
