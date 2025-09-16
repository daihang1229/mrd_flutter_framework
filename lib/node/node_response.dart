///
/// node 节点的相应返回值
class NodeResponse {
  /// 虚拟的默认的公共结果 sign
  static const signDefaultCommonResponseResult =
      "signDefaultCommonResponseResult";

  final String sign;

  /// 最终处理结果
  final bool success;

  /// 消息
  final String? message;

  /// 结果
  final Map<String, Map<String, dynamic>> _result;

  NodeResponse(this.sign, this.success, this._result, {this.message});

  /// 查找某个节点结果
  Map<String, dynamic> findNodeResult(String nodeSign) {
    return _result[nodeSign] ?? {};
  }

  /// 获取指定节点的结果
  dynamic findNodeResultV(String nodeSign, String key) {
    return _result[nodeSign]?[key];
  }

  /// 获取默认公共的结果
  dynamic findDefaultCommonResultV(String key) {
    return _result[signDefaultCommonResponseResult]?[key];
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

  /// 添加默认公共的结果
  void addDefaultCommonResult(String key, dynamic value) {
    addNodeResult(signDefaultCommonResponseResult, key, value);
  }

  /// 添加公共的结果
  void addDefaultCommonResults(Map<String, dynamic> result) {
    addNodeResults(signDefaultCommonResponseResult, result);
  }

  /// 错误构造
  factory NodeResponse.error(String sign,
      {String? message, Map<String, Map<String, dynamic>>? result}) {
    return NodeResponse(sign, false, result ?? {}, message: message);
  }

  /// 成功构造
  factory NodeResponse.success(String sign,
      {String? message, Map<String, Map<String, dynamic>>? result}) {
    return NodeResponse(sign, true, result ?? {}, message: message);
  }
}
