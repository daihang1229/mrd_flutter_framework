import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/abs_main_node.dart';
import 'package:mrd_flutter_framworks/node2/abs_main_node_2.dart';

///
/// 多 UI 的主节点
///
abstract class AbsMultipleUiMainNode2 extends AbsMainNode2 {
  AbsMultipleUiMainNode2(super.sign, super.request, {super.logicNodes});

  /// 构建UI
  List<Widget> build(BuildContext context);
}
