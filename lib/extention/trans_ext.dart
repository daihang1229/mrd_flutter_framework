///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/extention/trans_ext.dart
/// Description: 类型转换工具
///
/// 提供泛型类型转换功能，用于在不同类型之间进行转换
/// 主要用于列表元素类型转换场景
///

/// 类型转换函数类型定义
///
/// 定义从S类型到T类型的转换函数
///
/// 泛型参数:
/// - S: 源类型
/// - T: 目标类型
typedef Trans<S, T> = T Function(S s);

/// 解析列表并转换元素类型
///
/// 将一个类型为S的列表转换为类型为T的列表
/// 通过提供的转换函数对每个元素进行转换
///
/// 泛型参数:
/// - S: 源列表元素类型
/// - T: 目标列表元素类型
///
/// 参数:
/// - list: List<S> 源列表
/// - trans: Trans<S, T> 类型转换函数
///
/// 返回值:
/// - List<T> 转换后的列表
///
/// 使用示例:
/// ```dart
/// List<String> stringList = ['1', '2', '3'];
/// List<int> intList = parseList(stringList, (s) => int.parse(s));
/// ```
List<T> parseList<S, T>(List<S> list, Trans<S, T> trans) {
  final length = list.length;
  List<T> target = [];
  for (int i = 0; i < length; i++) {
    target.add(trans.call(list[i]));
  }
  return target;
}
