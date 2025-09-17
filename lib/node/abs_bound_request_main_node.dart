import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

///
/// 主节点的抽象
/// 主要是扩展了 request 在构造参数里传递
///
abstract class AbsBoundRequestMainNode extends AbsMainNode {
  /// 通过构造方法把参数传递过来
  NodeRequest request;

  AbsBoundRequestMainNode(super.sign, this.request, {super.logicNodes});

  /// 使用已经绑定好的 Request 进行执行
  @nonVirtual
  Future<NodeResponse> workWithBoundRequest(BuildContext context) async {
    return super.work(context, request);
  }
}
