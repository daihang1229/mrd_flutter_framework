import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/i_node.dart';
import 'package:mrd_flutter_framworks/node2/node_request.dart';
import 'package:mrd_flutter_framworks/node2/node_response.dart';

///
/// 主节点的接口
///
abstract class IMainNode extends INode {
  IMainNode(super.sign);

  /// 执行
  Future<NodeResponse> work(BuildContext context, NodeRequest request);
}
