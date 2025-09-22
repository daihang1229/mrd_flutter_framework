///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/loading_widget.dart
/// Description: 全屏加载组件，显示居中的加载动画
///
part of '../mrd_flutter_framworks.dart';

/// LoadingWidget - 全屏加载组件
///
/// 提供全屏加载状态的显示，在屏幕中央显示加载动画
///
/// 核心功能:
/// - 全屏显示加载状态
/// - 居中显示加载动画
/// - 提供统一的加载样式
///
/// 使用场景:
/// - 页面初始加载时显示
/// - 需要阻塞用户操作的加载场景
/// - 需要全屏显示加载状态的场景
class LoadingWidget extends StatelessWidget {
  /// 背景色
  final Color? bgColor;

  const LoadingWidget({
    super.key,
    this.bgColor,
  });

  /// 构建加载UI
  ///
  /// 创建一个全屏的加载界面，在中央显示加载动画
  ///
  /// 参数:
  /// - context: 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的加载UI组件
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20.0.w),
          color: bgColor ?? Colours.bg_fff9f9f9,
          child: const Center(
            child: mrdDarkLoading,
          ),
        ),
      ),
    );
  }
}
