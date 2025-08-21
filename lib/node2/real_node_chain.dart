import 'package:flutter/src/widgets/framework.dart';
import 'package:mrd_flutter_framworks/node2/i_logic_node.dart';
import 'package:mrd_flutter_framworks/node2/i_node.dart';
import 'package:mrd_flutter_framworks/node2/node_request.dart';
import 'package:mrd_flutter_framworks/node2/node_response.dart';

///
/// 真正的节点执行
///
class RealNodeChain implements IChain {
  /// 上下文
  final BuildContext _context;

  /// index
  final int _index;

  /// 参数
  final NodeRequest _request;

  /// 节点列表(逻辑节点)
  final List<ILogicNode> _nodes;

  RealNodeChain(this._context, this._index, this._request, this._nodes);

  @override
  Future<NodeResponse> proceed(NodeRequest request) {
    // index 不可能比节点数量还大
    if (_index >= _nodes.length) {
      throw Exception('节点执行异常, 节点索引越界');
    }
    // 构建下一个节点的 chain
    final next = RealNodeChain(_context, _index + 1, request, _nodes);
    // 执行当前节点
    return _nodes[_index].work(next);
  }

  @override
  NodeRequest request() {
    return _request;
  }

  @override
  BuildContext requestContext() {
    return _context;
  }
}
