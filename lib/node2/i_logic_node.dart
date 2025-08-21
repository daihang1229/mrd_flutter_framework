import 'package:mrd_flutter_framworks/node2/node_response.dart';

import 'i_node.dart';

/// 逻辑节点协议
abstract class ILogicNode extends INode {
  ILogicNode(super.sign);

  /// 执行
  Future<NodeResponse> work(IChain chain);
}
