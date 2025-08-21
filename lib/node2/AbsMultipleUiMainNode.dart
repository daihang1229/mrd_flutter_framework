import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/AbsMaiNode.dart';

///
/// 多 UI 的主节点
///
abstract class AbsMultipleUiMainNode extends AbsMainNode {
  AbsMultipleUiMainNode(super.sign, {super.logicNodes});

  /// 构建UI
  List<Widget> build(BuildContext context);
}
