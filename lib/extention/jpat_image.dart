///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/extention/JPatImage.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class JPatImage {
  static String filesPath = "";

  static Widget loadImageFromFileOrResource(
    String name, {
    double? width,
    double? height,
    AlignmentGeometry alignment = Alignment.center,
    BoxFit? fit,
    String package = "individual_driver",
    ImageRepeat repeat = ImageRepeat.noRepeat,
  }) {
    //只有Android 加此判断
    if (Platform.isIOS) {
      return Image.asset(name, width: width, height: height, alignment: alignment, fit: fit, package: package);
    }
    if (filesPath.isEmpty) {
      filesPath = CommonChannel.filesPath.getNotNull;
    }
    File file = File(filesPath + '/flutterCare/' + name);
    //是否存在
    if (file.existsSync()) {
      if ((width == null && height == null) || (width == 0.0 && height == 0.0)) {
        return AsperctRaioImage.file(
          file,
          filebBuilder: (context, snapshot, file) {
            return Image.file(
              file,
              width: snapshot.data != null ? snapshot.data!.width / 2 : null,
              height: snapshot.data != null ? snapshot.data!.height / 2 : null,
              alignment: alignment,
              fit: fit,
              repeat: repeat,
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
        repeat: repeat,
      );
    } else {
      return Image.asset(
        name,
        width: width,
        height: height,
        alignment: alignment,
        fit: fit,
        package: package,
        repeat: repeat,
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
      filesPath = CommonChannel.filesPath.getNotNull;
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
