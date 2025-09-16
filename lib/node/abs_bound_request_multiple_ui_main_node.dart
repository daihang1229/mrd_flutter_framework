import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node/abs_bound_request_main_node.dart';

///
/// 多 UI 的主节点
///
abstract class AbsBoundRequestMultipleUiMainNode extends AbsBoundRequestMainNode {
  AbsBoundRequestMultipleUiMainNode(super.sign, super.request, {super.logicNodes});

  /// 构建UI
  List<Widget> build(BuildContext context);
}
