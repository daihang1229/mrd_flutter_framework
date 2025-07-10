///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/progress_view.dart
/// Description: 进度指示器组件
///
part of '../mrd_flutter_framworks.dart';

/// ProgressView - 进度指示器组件
///
/// 一个简单的居中圆形进度指示器组件，用于显示加载状态
///
/// 使用场景:
/// - 数据加载过程中的等待提示
/// - 网络请求过程中的加载状态展示
/// - 任何需要显示进度或等待状态的场景
class ProgressView extends StatelessWidget {
  /// 创建一个进度指示器组件
  ///
  /// 组件会在父容器中居中显示一个固定大小的圆形进度指示器
  const ProgressView({super.key});

  /// 构建进度指示器组件
  ///
  /// 返回一个居中的圆形进度指示器，大小为24x24逻辑像素
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 24.0.w,
        height: 24.0.w,
        child: CircularProgressIndicator(
          strokeWidth: 2.0.w,
        ),
      ),
    );
  }
}
