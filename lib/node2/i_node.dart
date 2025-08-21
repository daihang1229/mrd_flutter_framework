import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/node_request.dart';
import 'package:mrd_flutter_framworks/node2/node_response.dart';

///
/// 节点定义
///
abstract class INode {
  final String sign;

  INode(this.sign);
}

/// 联调的节点定义
abstract class IChain {
  /// 获取上下文
  BuildContext requestContext();

  /// 获取请求参数
  NodeRequest request();

  /// 继续
  Future<NodeResponse> proceed(NodeRequest request);
}
