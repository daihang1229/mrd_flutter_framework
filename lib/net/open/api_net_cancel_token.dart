/// ApiNet 请求取消令牌
///
/// 用于取消一个或多个正在进行的网络请求。
/// 支持多个请求共享同一个 Token。
///
/// **使用示例：**
/// ```dart
/// // 1. 创建取消令牌
/// final cancelToken = ApiNetCancelToken();
///
/// // 2. 发起请求时绑定 token
/// final resp = await ApiNet.transmit<UserDto>(
///   '/api/user',
///   respFormat: UserDto.fromJson,
/// ).withCancelToken(cancelToken).execute();
///
/// // 3. 需要取消时
/// cancelToken.cancel('用户离开页面');
///
/// // 检查是否被取消
/// if (resp.isCancelled) {
///   print('请求被取消: ${resp.error?.message}');
/// }
/// ```
///
/// **页面生命周期管理：**
/// ```dart
/// class _UserPageState extends State<UserPage> {
///   final ApiNetCancelToken _cancelToken = ApiNetCancelToken();
///
///   @override
///   void dispose() {
///     // 页面销毁时取消所有请求
///     _cancelToken.cancel('页面销毁');
///     super.dispose();
///   }
/// }
/// ```
class ApiNetCancelToken {
  bool _isCancelled = false;
  String? _reason;
  final List<void Function(String?)> _cancelCallbacks = [];

  /// 是否已取消
  bool get isCancelled => _isCancelled;

  /// 取消原因
  String? get reason => _reason;

  /// 取消请求
  ///
  /// 调用此方法后，所有使用此 Token 的请求都会被取消。
  /// 如果请求正在进行中，会立即返回取消错误。
  /// 如果请求还未开始，则不会发送请求。
  ///
  /// [reason] 取消原因，可选，用于描述取消的原因
  void cancel([String? reason]) {
    if (_isCancelled) return;

    _isCancelled = true;
    _reason = reason;

    // 通知所有注册的回调
    for (final callback in List.from(_cancelCallbacks)) {
      callback(reason);
    }
    _cancelCallbacks.clear();
  }

  /// 注册取消回调（内部方法）
  void registerCallback(void Function(String?) callback) {
    if (_isCancelled) {
      callback(_reason);
    } else {
      _cancelCallbacks.add(callback);
    }
  }

  /// 移除取消回调（内部方法）
  void unregisterCallback(void Function(String?) callback) {
    _cancelCallbacks.remove(callback);
  }

  @override
  String toString() {
    if (_isCancelled) {
      return 'ApiNetCancelToken(cancelled: true, reason: $_reason)';
    }
    return 'ApiNetCancelToken(cancelled: false)';
  }
}
