///
/// Node 的请求参数
///
class NodeRequest {
  /// 传递的参数
  /// 参数的格式为: 节点标识 -> 参数
  final Map<String, Map<String, dynamic>> _params;

  NodeRequest(this._params);

  /// 重新创建一个新的 builder 构造者
  NodeRequestBuilder newBuilder() {
    return NodeRequestBuilder(request: this);
  }

  /// 查询节点参数
  Map<String, dynamic> findNodeParams(String nodeSign) {
    return _params[nodeSign] ?? {};
  }
}

/// node 请求的构造器
class NodeRequestBuilder {
  /// 参数
  /// 参数的格式为: 节点标识 -> 参数
  final Map<String, Map<String, dynamic>> _params = {};

  NodeRequestBuilder({NodeRequest? request}) {
    final params = request?._params ?? {};
    _params.addAll(params);
  }

  /// 添加节点参数
  NodeRequestBuilder addNodeParam(String nodeSign, String key, dynamic value) {
    final params = _params[nodeSign] ??= {};
    params[key] = value;
    return this;
  }

  /// 一次性添加多个节点参数
  NodeRequestBuilder addNodeParams(
      String nodeSign, Map<String, dynamic> param) {
    final params = _params[nodeSign] ??= {};
    params.addAll(param);
    return this;
  }

  /// 构建请求参数
  NodeRequest build() {
    return NodeRequest(_params);
  }
}
