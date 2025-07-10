///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/loading_translucence_widget.dart
/// Description: 半透明加载组件，在内容上方显示半透明加载动画
///
part of '../mrd_flutter_framworks.dart';

/// LoadingTranslucenceWidget - 半透明加载组件
///
/// 在内容上方显示半透明加载动画，不阻塞用户查看底层内容
///
/// 核心功能:
/// - 在现有内容上方显示半透明遮罩
/// - 在遮罩中心显示加载动画
/// - 保持底层内容可见但不可交互
///
/// 使用场景:
/// - 需要显示加载状态但不希望完全阻塞用户查看内容的场景
/// - 后台数据刷新时保持界面可见
/// - 需要轻量级加载提示的场景
class LoadingTranslucenceWidget extends StatelessWidget {
  /// 底层内容组件
  ///
  /// 在半透明加载层下方显示的内容
  final Widget content;

  /// 构造函数
  ///
  /// 创建一个半透明加载组件
  ///
  /// 参数:
  /// - content: 底层内容组件
  /// - key: 组件标识符
  const LoadingTranslucenceWidget(this.content, {super.key});

  /// 构建半透明加载UI
  ///
  /// 创建一个包含底层内容和半透明加载层的堆叠布局
  ///
  /// 参数:
  /// - context: 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的半透明加载UI组件
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          content,
          Container(
            padding: EdgeInsets.all(20.0.w),
            color: Colours.bg_33000000,
            child: const Center(child: mrdDarkLoading),
          ),
        ],
      ),
    );
  }
}
