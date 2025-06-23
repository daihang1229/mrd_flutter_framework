///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/extention/JPatImage.dart
/// Description: 图片加载工具类
///
/// 提供统一的图片加载方法，支持从文件系统或资源包加载图片
/// 优先从文件系统加载，如果文件不存在则从资源包加载
/// 主要用于Android平台的热更新场景
///
part of jd.mrd_flutter_frameworks;

/// JPatImage - 图片加载工具类
///
/// 提供统一的图片加载方法，支持从文件系统或资源包加载图片
/// 优先从文件系统加载，如果文件不存在则从资源包加载
///
/// 核心功能:
/// - 从文件系统或资源包加载图片
/// - 支持自动适配图片尺寸
/// - 支持热更新场景下的图片资源替换
///
/// 使用场景:
/// - 应用内图片资源加载
/// - 热更新后的图片资源加载
/// - 统一的图片加载接口
class JPatImage {
  /// 文件系统路径
  ///
  /// 存储图片文件的根路径，由原生平台提供
  static String filesPath = "";

  /// 从文件系统或资源包加载图片
  ///
  /// 优先从文件系统加载图片，如果文件不存在则从资源包加载
  /// 支持自动适配图片尺寸
  ///
  /// 参数:
  /// - name: String 图片资源名称
  /// - width: double? 图片宽度，如果为null则使用图片原始宽度
  /// - height: double? 图片高度，如果为null则使用图片原始高度
  /// - alignment: AlignmentGeometry 图片对齐方式，默认为居中
  /// - fit: BoxFit? 图片填充模式
  /// - package: String 资源包名称，默认为"individual_driver"
  /// - repeat: ImageRepeat 图片重复模式，默认为不重复
  ///
  /// 返回值:
  /// - Widget 图片组件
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
      return Image.asset(name,
          width: width,
          height: height,
          alignment: alignment,
          fit: fit,
          package: package);
    }
    if (filesPath.isEmpty) {
      filesPath = CommonChannel.filesPath.getNotNull;
    }
    File file = File('$filesPath/flutterCare/$name');
    //是否存在
    if (file.existsSync()) {
      if ((width == null && height == null) ||
          (width == 0.0 && height == 0.0)) {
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

  /// 加载图片提供者
  ///
  /// 优先从文件系统加载图片提供者，如果文件不存在则从资源包加载
  /// 用于需要ImageProvider的场景，如背景图片、装饰图片等
  ///
  /// 参数:
  /// - name: String 图片资源名称
  /// - package: String 资源包名称，默认为"individual_driver"
  ///
  /// 返回值:
  /// - ImageProvider 图片提供者，可能是FileImage或AssetImage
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
    File file = File('$filesPath/flutterCare/$name');
    //是否存在
    if (file.existsSync()) {
      return FileImage(file);
    } else {
      return AssetImage(name, package: package);
    }
  }
}
