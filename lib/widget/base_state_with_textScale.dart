///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/base_state_with_textScale.dart
/// Description: 支持文本缩放的基础状态类，提供文本大小控制功能
///
part of '../mrd_flutter_framworks.dart';

/// BaseStateWithTextScale - 支持文本缩放的基础状态类
///
/// 扩展自BaseState，添加了文本缩放功能和页面保活能力
/// 通过TextScaleProvider控制应用内文本的缩放比例
///
/// 核心功能:
/// - 文本缩放控制
/// - 页面状态保活
/// - 提供构建主体内容的抽象方法
///
/// 使用场景:
/// - 需要控制文本大小的页面
/// - 需要保持页面状态的场景
/// - 需要统一文本缩放比例的应用
abstract class BaseStateWithTextScale<T extends StatefulWidget>
    extends BaseState<T> with AutomaticKeepAliveClientMixin {
  /// 构建页面主体内容
  ///
  /// 子类必须实现此方法，提供页面的具体内容
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 页面主体内容组件
  @protected
  Widget buildBodyWidget(BuildContext context);

  /// 构建页面
  ///
  /// 重写父类方法，添加文本缩放功能
  /// 通过Consumer监听TextScaleProvider的变化，应用文本缩放
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 应用了文本缩放的页面内容
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer<TextScaleProvider>(builder: (context, appInfo, _) {
      return MediaQuery(
        data:
            MediaQuery.of(context).copyWith(textScaleFactor: appInfo.textScale),
        child: buildBodyWidget(context),
      );
    });
  }

  /// 页面保活控制
  ///
  /// 控制页面是否需要保持状态，默认为true
  /// 当页面不可见时，如果返回true，则保持页面状态不销毁
  ///
  /// 返回值:
  /// - bool 是否保持页面状态
  @override
  @protected
  bool get wantKeepAlive => true;
}

/// BaseStateWithLifecycleWithTextScale - 支持生命周期和文本缩放的基础状态类
///
/// 扩展自BaseStateWithLifecycle，添加了文本缩放功能和页面保活能力
/// 结合了生命周期管理和文本缩放控制功能
///
/// 核心功能:
/// - 文本缩放控制
/// - 页面状态保活
/// - 生命周期管理
/// - 提供构建主体内容的抽象方法
///
/// 使用场景:
/// - 需要控制文本大小并监听生命周期的页面
/// - 需要保持页面状态的场景
/// - 需要统一文本缩放比例的应用
abstract class BaseStateWithLifecycleWithTextScale<T extends StatefulWidget>
    extends BaseStateWithLifecycle<T> with AutomaticKeepAliveClientMixin {
  /// 构建页面主体内容
  ///
  /// 子类必须实现此方法，提供页面的具体内容
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 页面主体内容组件
  @protected
  Widget buildBodyWidget(BuildContext context);

  /// 构建页面
  ///
  /// 重写父类方法，添加文本缩放功能
  /// 通过Consumer监听TextScaleProvider的变化，应用文本缩放
  ///
  /// 参数:
  /// - context: BuildContext 构建上下文
  ///
  /// 返回值:
  /// - Widget 应用了文本缩放的页面内容
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer<TextScaleProvider>(builder: (context, appInfo, _) {
      return MediaQuery(
        data:
            MediaQuery.of(context).copyWith(textScaleFactor: appInfo.textScale),
        child: buildBodyWidget(context),
      );
    });
  }

  /// 页面保活控制
  ///
  /// 控制页面是否需要保持状态，默认为true
  /// 当页面不可见时，如果返回true，则保持页面状态不销毁
  ///
  /// 返回值:
  /// - bool 是否保持页面状态
  @override
  @protected
  bool get wantKeepAlive => true;
}
