///
/// node 节点的相应返回值
class NodeResponse {
  /// 最终处理结果
  final bool success;

  /// 消息
  final String? message;

  /// 结果
  final Map<String, Map<String, dynamic>> _result;

  NodeResponse(this.success, this._result, {this.message});

  /// 查找某个节点结果
  Map<String, dynamic> findNodeResult(String nodeSign) {
    return _result[nodeSign] ?? {};
  }

  /// 添加节点结果
  void addNodeResults(String nodeSign, Map<String, dynamic> result) {
    final results = _result[nodeSign] ??= {};
    results.addAll(result);
  }

  /// 添加节点结果
  void addNodeResult(String nodeSign, String key, dynamic value) {
    final result = _result[nodeSign] ??= {};
    result[key] = value;
  }
}
