import 'package:mrd_flutter_framworks/node/AbsNode.dart';

///
/// 逻辑节点
///
abstract class AbsLogicNode extends AbsNode {
  /// 优先级, 优先级越高越先执行
  final int priority;

  AbsLogicNode(super.sign, this.priority);
}
