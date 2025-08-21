import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/AbsLogicNode.dart';
import 'package:mrd_flutter_framworks/node2/IMainNode.dart';
import 'package:mrd_flutter_framworks/node2/RealNodeChain.dart';
import 'package:mrd_flutter_framworks/node2/request.dart';
import 'package:mrd_flutter_framworks/node2/response.dart';

///
/// 主节点
///
abstract class AbsMainNode extends IMainNode {
  final List<AbsLogicNode>? logicNodes;

  AbsMainNode(super.sign, {this.logicNodes});

  /// 工作流
  /// 不允许继承再次重写
  @override
  @nonVirtual
  Future<Response> work(BuildContext context, Request request) async {
    // 节点的开头
    final chain = RealNodeChain(context, 0, request, logicNodes ?? []);
    // 等待链式执行完成
    final response = await chain.proceed(request);
    // 如果 context 失效了, 那么返回错误
    if (!context.mounted) {
      return Response(false, {}, message: "context is not mounted.");
    }
    // 处理结果
    return process(context, request, response);
  }

  /// 处理结果
  Future<Response> process(
      BuildContext context, Request request, Response response);
}
