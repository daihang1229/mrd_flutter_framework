///
/// Node 的请求参数
///
class NodeRequest {
  /// 传递的参数
  /// 参数的格式为: 节点标识 -> 参数
  final Map<String, Map<String, dynamic>> _params;

  /// 主节点的 sign
  final String _mainNodeSign;

  NodeRequest(this._params, this._mainNodeSign);

  /// 重新创建一个新的 builder 构造者
  NodeRequestBuilder newBuilder() {
    return NodeRequestBuilder(request: this);
  }

  /// 查询节点参数
  Map<String, dynamic> findNodeParams(String nodeSign) {
    return _params[nodeSign] ?? {};
  }

  /// 查询主节点的参数
  Map<String, dynamic> findMainNodeParams() {
    return _params[_mainNodeSign] ?? {};
  }

  /// 获取节点的参数
  dynamic getNodeParam(String nodeSign, String key) {
    return _params[nodeSign]?[key];
  }

  /// 获取主节点参数
  dynamic getMainNodeParam(String key) {
    return _params[_mainNodeSign]?[key];
  }

  /// 获取参数, 优先从 sign 节点中获取, 如果 sign 节点中没有, 再从 main 节点中获取
  dynamic getParamInSignNodeOrMainNode(String sign, String key) {
    return getNodeParam(sign, key) ?? getMainNodeParam(key);
  }

  /// 获取参数
  /// main -> every other 顺序
  dynamic getParam(String key) {
    // 优先在 main 中, 找不到的话, 再从其他节点中找
    dynamic value = _params[_mainNodeSign]?[key];
    if (value != null) {
      return value;
    }

    // 遍历所有非主节点的数据, 如果包含 key 就返回
    for (var nodeSign in _params.keys) {
      if (nodeSign == _mainNodeSign) {
        continue;
      }
      value = _params[nodeSign]?[key];
      if (value != null) {
        return value;
      }
    }

    return null;
  }
}

/// node 请求的构造器
class NodeRequestBuilder {
  /// 主节点的默认 sign, 如果外部没有设置的话, 默认就是它
  static const defaultMainNodeSign = "main";

  /// 参数
  /// 参数的格式为: 节点标识 -> 参数
  final Map<String, Map<String, dynamic>> _params = {};

  /// 主节点的 sign
  String? _mainNodeSign;

  NodeRequestBuilder({NodeRequest? request}) {
    final params = request?._params ?? {};
    _params.addAll(params);
    _mainNodeSign = request?._mainNodeSign ?? defaultMainNodeSign;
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

  /// 设置主节点的 sign
  NodeRequestBuilder mainNodeSign(String mainNodeSign) {
    _mainNodeSign = mainNodeSign;
    return this;
  }

  /// 给主节点添加参数
  /// 必须在 mainNodeSign 之后才有效
  NodeRequestBuilder addMainNodeParam(String key, dynamic value) {
    return addNodeParam(_mainNodeSign ?? defaultMainNodeSign, key, value);
  }

  /// 给主节点添加多个参数
  /// 必须在 mainNodeSign 之后才有效
  NodeRequestBuilder addMainNodeParams(Map<String, dynamic> param) {
    return addNodeParams(_mainNodeSign ?? defaultMainNodeSign, param);
  }

  /// 构建请求参数
  NodeRequest build() {
    return NodeRequest(_params, _mainNodeSign ?? defaultMainNodeSign);
  }
}
