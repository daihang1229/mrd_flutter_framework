import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/abs_main_node.dart';

///
/// 带 UI 的主节点
///
abstract class AbsUiMainNode extends AbsMainNode {
  AbsUiMainNode(super.sign, {super.logicNodes});

  /// 构建UI
  Widget build(BuildContext context);

}
