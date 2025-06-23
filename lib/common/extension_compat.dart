///
/// Author: hele40
/// Date: 2020/6/16
/// FilePath: /mrd_flutter_framworks/lib/common/extension_compat.dart
/// Description: Dart扩展兼容工具，为基础类型提供额外功能
///
part of jd.mrd_flutter_frameworks;

/// IterableExtension - Iterable类型的扩展
///
/// 为Dart的Iterable类型提供额外的实用方法
/// 增强了集合操作的功能和灵活性
///
/// 核心功能:
/// - 提供带索引的遍历方法
/// - 支持条件中断遍历
///
/// 使用场景:
/// - 需要同时获取元素和索引的遍历操作
/// - 需要在特定条件下中断遍历的场景
extension IterableExtension on Iterable {
  /// 带索引的forEach方法
  ///
  /// 遍历集合中的每个元素，同时提供元素索引
  /// 支持通过返回true来中断遍历
  ///
  /// 参数:
  /// - f: bool Function(E element, int index) 处理函数，接收元素和索引作为参数
  ///   返回true表示中断遍历，返回false或null表示继续遍历
  ///
  /// 示例:
  /// ```dart
  /// ['a', 'b', 'c'].forEachIndex((element, index) {
  ///   print('$index: $element');
  ///   return index == 1; // 当索引为1时中断遍历
  /// });
  /// // 输出:
  /// // 0: a
  /// // 1: b
  /// ```
  void forEachIndex<E>(bool Function(E element, int index) f) {
    var i = -1;
    for (E element in this) {
      final isBreak = f(element, ++i);
      if (isBreak) {
        break;
      }
    }
  }
}
