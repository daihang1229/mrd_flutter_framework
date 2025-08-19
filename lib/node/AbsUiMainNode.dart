import 'package:flutter/material.dart';

import 'AbsMainNode.dart';

///
/// ui 主节点
///
abstract class AbsUiMainNode extends AbsMainNode {
  AbsUiMainNode(super.sign, {super.logicNodes});

  /// 构建UI
  Widget build(BuildContext context);
}
