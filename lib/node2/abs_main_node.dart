import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/abs_logic_node.dart';
import 'package:mrd_flutter_framworks/node2/final_logic_node.dart';
import 'package:mrd_flutter_framworks/node2/i_logic_node.dart';
import 'package:mrd_flutter_framworks/node2/i_main_node.dart';
import 'package:mrd_flutter_framworks/node2/real_node_chain.dart';
import 'package:mrd_flutter_framworks/node2/node_request.dart';
import 'package:mrd_flutter_framworks/node2/node_response.dart';

///
/// 主节点
///
abstract class AbsMainNode extends IMainNode {
  List<AbsLogicNode>? logicNodes;

  AbsMainNode(super.sign, {this.logicNodes});

  /// 添加逻辑节点
  void addLogicNode(AbsLogicNode logicNode) {
    // 为空的话, 初始化下
    logicNodes ??= [];
    // 添加进去
    logicNodes?.add(logicNode);
  }

  /// 移除逻辑节点
  void removeLogicNode(AbsLogicNode logicNode) {
    // 去除
    logicNodes?.remove(logicNode);
  }

  /// 工作流
  /// 不允许继承再次重写
  @override
  @nonVirtual
  Future<NodeResponse> work(BuildContext context, NodeRequest request) async {
    // 合并逻辑节点
    List<ILogicNode> logicNodes = [];
    if (this.logicNodes != null) {
      logicNodes.addAll(this.logicNodes!);
    }
    // 添加下尾部的节点
    logicNodes.add(FinalLogicNode());

    // 节点的开头
    final chain = RealNodeChain(context, 0, request, logicNodes);
    // 等待链式执行完成
    final response = await chain.proceed(request);
    // 如果 context 失效了, 那么返回错误
    if (!context.mounted) {
      return NodeResponse(sign, false, {}, message: "context is not mounted.");
    }
    // 处理结果
    return process(context, request, response);
  }

  /// 处理结果
  Future<NodeResponse> process(
      BuildContext context, NodeRequest request, NodeResponse response);
}
