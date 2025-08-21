import 'package:mrd_flutter_framworks/node2/response.dart';

import 'INode.dart';

/// 逻辑节点协议
abstract class ILogicNode extends INode {
  ILogicNode(super.sign);

  /// 执行
  Future<Response> work(IChain chain);
}
