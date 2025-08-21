import 'package:flutter/material.dart';

import 'abs_main_node.dart';

///
/// 多 ui 主节点
///
abstract class AbsMultipleUiMainNode extends AbsMainNode {
  AbsMultipleUiMainNode(super.sign, {super.logicNodes});

  /// 构建UI
  List<Widget> build(BuildContext context);
}
