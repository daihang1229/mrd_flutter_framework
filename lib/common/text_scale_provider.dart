///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-18 18:30:49
/// FilePath: /mrd_flutter_framworks/lib/common/text_scale_provider.dart
/// Description: 文本缩放比例提供者，用于管理应用的文本大小设置
///
part of jd.mrd_flutter_frameworks;

/// TextScaleProvider - 文本缩放比例提供者
///
/// 管理应用的文本缩放比例，提供设置和获取文本缩放比例的方法
/// 支持标准字体和大字体两种模式，并提供持久化存储
///
/// 核心功能:
/// - 设置和获取文本缩放比例
/// - 持久化存储文本缩放设置
/// - 提供不受系统字体大小影响的Widget包装
///
/// 使用场景:
/// - 应用内字体大小调整
/// - 无障碍功能支持
/// - 用户偏好设置
class TextScaleProvider with ChangeNotifier {
  /// 文本缩放比例的SharedPreferences键
  ///
  /// 用于持久化存储文本缩放比例设置
  static const String TEXT_SCALE = "text_scale";

  /// 默认文本缩放比例
  ///
  /// 默认使用大字体模式
  static const double TEXT_SCALE_DEFAULT = TEXT_SCALE_LARGE;

  /// 标准字体缩放比例
  ///
  /// 标准字体大小，缩放比例为1.0
  static const double TEXT_SCALE_STANDARD = 1.0;

  /// 大字体缩放比例
  ///
  /// 大字体大小，缩放比例为1.2
  static const double TEXT_SCALE_LARGE = 1.2;

  /// 当前文本缩放比例
  ///
  /// 存储当前应用的文本缩放比例值
  double _textScale = TEXT_SCALE_DEFAULT;

  /// 获取当前文本缩放比例
  ///
  /// 返回值:
  /// - double 当前文本缩放比例
  double get textScale => _textScale;

  /// 构造函数
  ///
  /// 初始化文本缩放比例，从SharedPreferences中读取存储的值
  /// 如果没有存储值，则使用默认值
  TextScaleProvider() {
    _save(SpUtil.getDouble(TEXT_SCALE)!);
  }

  /// 获取不随系统字体大小变化的Widget
  ///
  /// 创建一个MediaQuery包装，使子Widget不受系统字体大小设置的影响
  /// 固定使用1.0的缩放比例
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  /// - child: Widget 子Widget
  ///
  /// 返回值:
  /// - Widget 包装后的Widget
  Widget getNoChangeSizeWidget(BuildContext context, Widget child) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
      child: child,
    );
  }

  /// 修改文本缩放比例
  ///
  /// 设置新的文本缩放比例，并通知监听者
  ///
  /// 参数:
  /// - textScale: double 新的文本缩放比例
  changeTextScale(double textScale) {
    _save(textScale);
    notifyListeners();
  }

  /// 保存文本缩放比例
  ///
  /// 将文本缩放比例保存到内存和SharedPreferences中
  /// 如果传入值为0.0，则使用默认值
  ///
  /// 参数:
  /// - textScale: double 要保存的文本缩放比例
  _save(double textScale) {
    if (textScale == 0.0) {
      textScale = TEXT_SCALE_DEFAULT;
    }
    SpUtil.putDouble(TEXT_SCALE, textScale);
    _textScale = textScale;
  }

  /// 获取文本缩放比例的描述文本
  ///
  /// 根据当前文本缩放比例返回对应的描述文本
  ///
  /// 返回值:
  /// - String 文本缩放比例的描述文本，如"标准字体"或"大字体"
  String getTextScaleDefinition() {
    if (_textScale == TEXT_SCALE_STANDARD) {
      return "标准字体";
    } else if (_textScale == TEXT_SCALE_LARGE) {
      return "大字体";
    }
    if (TEXT_SCALE_DEFAULT == TEXT_SCALE_STANDARD) {
      return "标准字体";
    } else if (TEXT_SCALE_DEFAULT == TEXT_SCALE_LARGE) {
      return "大字体";
    }
    return "";
  }
}
