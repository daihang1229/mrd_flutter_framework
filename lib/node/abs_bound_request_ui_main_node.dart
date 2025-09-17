import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node/abs_bound_request_main_node.dart';

///
/// 带 UI 的主节点
///
abstract class AbsBoundRequestUiMainNode extends AbsBoundRequestMainNode {
  AbsBoundRequestUiMainNode(super.sign, super.request, {super.logicNodes});

  /// 构建UI
  Widget build(BuildContext context);
}
