///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_base_callback.dart
/// Description: 网络请求回调基础实现
///
/// 提供统一的网络请求回调处理
/// 实现HttpCallBack接口，并对回调进行包装处理
/// 主要用于处理网络请求的各个生命周期事件
///
part of jd.mrd_flutter_frameworks;

/// DriverAppBaseHttpCallBack - 网络请求回调基础实现类
///
/// 实现HttpCallBack接口，提供网络请求回调的基础实现
/// 通过装饰器模式包装实际的回调对象，对回调进行统一处理
///
/// 核心功能:
/// - 处理网络请求的各个生命周期事件
/// - 对错误消息进行处理，防止溢出
/// - 对空响应进行处理，提供默认值
///
/// 使用场景:
/// - 网络请求的回调处理
/// - 错误消息的统一处理
/// - 请求生命周期的监控
class DriverAppBaseHttpCallBack implements HttpCallBack {
  /// 实际的回调对象
  ///
  /// 通过装饰器模式包装的实际回调对象
  HttpCallBack subCallback;

  /// 构造函数
  ///
  /// 参数:
  /// - subCallback: HttpCallBack 实际的回调对象
  DriverAppBaseHttpCallBack(this.subCallback);

  /// 请求完成回调
  ///
  /// 当请求完成时（无论成功或失败）调用
  ///
  /// 参数:
  /// - isSuccess: bool 请求是否成功
  /// - tag: String 请求标识
  @override
  void onComplete(bool isSuccess, String tag) {
    subCallback.onComplete(isSuccess, tag);
  }

  /// 请求错误回调
  ///
  /// 当请求发生错误时调用，使用固定的溢出提示消息
  ///
  /// 参数:
  /// - exception: Exception? 异常对象
  /// - msg: String 错误消息
  /// - tag: String 请求标识
  @override
  void onError(Exception? exception, String msg, String tag) {
    subCallback.onError(exception, NetWorkString.NETWORK_LOG_OVERFLOW, tag);
  }

  /// 请求失败回调
  ///
  /// 当请求失败时调用，对失败消息进行处理，防止溢出
  ///
  /// 参数:
  /// - failureMsg: String 失败消息
  /// - tag: String 请求标识
  @override
  void onFailureCallBack(String failureMsg, String tag) {
    subCallback.onFailureCallBack(
        NetWorkString.fixOverflowChar(failureMsg), tag);
  }

  /// 请求开始回调
  ///
  /// 当请求开始时调用
  ///
  /// 参数:
  /// - tag: String 请求标识
  @override
  void onStartCallBack(String tag) {
    subCallback.onStartCallBack(tag);
  }

  /// 请求成功回调
  ///
  /// 当请求成功时调用，对空响应进行处理，提供默认值
  ///
  /// 参数:
  /// - response: BaseResponse? 响应对象
  /// - tag: String 请求标识
  @override
  void onSuccessCallBack(BaseResponse? response, String tag) {
    subCallback.onSuccessCallBack(
        response ?? BaseResp(code: 2, message: '响应数据为空', data: null), tag);
  }
}
