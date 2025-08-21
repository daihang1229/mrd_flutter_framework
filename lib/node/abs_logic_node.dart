import 'package:mrd_flutter_framworks/node/abs_main_node.dart';
import 'package:mrd_flutter_framworks/node/abs_node.dart';

///
/// 逻辑节点
///
abstract class AbsLogicNode extends AbsNode {
  /// 优先级, 优先级越高越先执行
  final int priority;
  /// 当前所属的主节点
  final AbsMainNode mainNode;

  AbsLogicNode(super.sign, this.priority, this.mainNode);
}
