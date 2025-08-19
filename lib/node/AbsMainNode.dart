import 'package:mrd_flutter_framworks/node/AbsNode.dart';

///
/// 主节点逻辑
///
abstract class AbsMainNode extends AbsNode {
  /// 主节点构造函数, 传入节点的唯一标识和可能存在的逻辑节点
  AbsMainNode(super.sign, {super.logicNodes});
}
