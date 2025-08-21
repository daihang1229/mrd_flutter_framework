import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/node2/INode.dart';
import 'package:mrd_flutter_framworks/node2/request.dart';
import 'package:mrd_flutter_framworks/node2/response.dart';

///
/// 主节点的接口
///
abstract class IMainNode extends INode {
  IMainNode(super.sign);

  /// 执行
  Future<Response> work(BuildContext context, Request request);
}
