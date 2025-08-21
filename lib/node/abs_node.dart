import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node/abs_main_node.dart';

import 'abs_logic_node.dart';

///
/// 节点的顶层协议
///
abstract class AbsNode {
  /// 节点的唯一标识
  final String sign;

  /// 逻辑节点
  List<AbsLogicNode> logicNodes = [];

  AbsNode(this.sign, {this.logicNodes = const []});

  /// 新增逻辑节点
  void addLogicNode(AbsLogicNode node) {
    logicNodes.add(node);
  }

  /// 移除逻辑节点
  void removeLogicNode(AbsLogicNode node) {
    logicNodes.remove(node);
  }

  /// 是否是主节点
  bool isMainNode() => this is AbsMainNode;

  /// 是否是逻辑节点
  bool isLogicNode() => this is AbsLogicNode;

  /// 节点的执行
  /// @return 返回执行结果
  @nonVirtual
  Future<bool> run(BuildContext context,
      {Map<String, Map<String, dynamic>>? request}) async {
    // 做些准备工作
    // 如果准备失败了, 直接失败返回
    if (!context.mounted) {
      return false;
    }
    if (!await prepare(context, request: request)) {
      return false;
    }
    // 对逻辑节点进行排序, 优先级高的先执行
    logicNodes.sort((a, b) => a.priority.compareTo(b.priority));
    // 一次去执行所有的逻辑节点
    for (var node in logicNodes) {
      // 如果 context 没有了, 直接返回 false
      if (!context.mounted) {
        return false;
      }
      // run logic node
      if (!(await node.run(context, request: request))) {
        return false;
      }
    }

    if (!context.mounted) {
      return false;
    }

    // 执行最终要做的事情, 回归
    return await work(context, request: request);
  }

  /// 执行前的准备工作
  Future<bool> prepare(BuildContext context,
      {Map<String, Map<String, dynamic>>? request}) async {
    return true;
  }

  /// 最终要做的事情
  /// 走到这里, 说明已经所有的逻辑节点都执行完了
  Future<bool> work(BuildContext context,
      {Map<String, Map<String, dynamic>>? request}) async {
    return true;
  }
}
