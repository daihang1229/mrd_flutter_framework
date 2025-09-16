import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

///
/// 主节点的抽象 2
/// 主要是扩展了 request 在构造参数里传递
///
abstract class AbsMainNode2 extends AbsMainNode {
  /// 通过构造方法把参数传递过来
  NodeRequest request;

  AbsMainNode2(super.sign, this.request, {super.logicNodes});

  /// 工作方法 2
  @nonVirtual
  Future<NodeResponse> work2(BuildContext context) async {
    return super.work(context, request);
  }
}
