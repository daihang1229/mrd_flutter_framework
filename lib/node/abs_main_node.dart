import 'package:mrd_flutter_framworks/node/abs_node.dart';

///
/// 主节点逻辑
///
abstract class AbsMainNode extends AbsNode {
  /// 保存各个节点执行的结果
  final Map<String, Map<String, dynamic>> _result = {};

  /// 主节点构造函数, 传入节点的唯一标识和可能存在的逻辑节点
  AbsMainNode(super.sign, {super.logicNodes});

  /// 保存结果
  void addResults(String nodeSign, Map<String, dynamic> result) {
    _result[nodeSign] = result;
  }

  /// 保存结果
  void addResult(String nodeSign, String key, dynamic value) {
    _result[nodeSign] ??= {};
    _result[nodeSign]![key] = value;
  }
}
