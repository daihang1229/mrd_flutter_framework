///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 14:35:13
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_builder.dart
/// Description: 网络请求构建器扩展实现
///
/// 提供基于WLWgHttpBuilder的扩展实现，适配京东物流司机端的网络请求需求
/// 包含错误处理、URL构建、回调包装等功能
/// 支持不同环境的URL配置
///
part of jd.mrd_flutter_frameworks;

/// DriverAppWLWgHttpBuilder - 京东物流司机端网络请求构建器
///
/// 继承自WLWgHttpBuilder，提供适配京东物流司机端的网络请求构建功能
/// 自动配置应用ID、Cookie、客户端类型等通用参数
/// 支持不同环境的URL配置
///
/// 核心功能:
/// - 自动配置通用请求参数
/// - 错误处理和回调包装
/// - 环境感知的URL构建
/// - 登录状态检查
///
/// 使用场景:
/// - 京东物流司机端的网络请求构建
/// - API调用的统一入口
class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder {
  /// 请求路径
  ///
  /// 存储当前请求的路径，用于构建完整URL
  String _UrlPath = "";

  /// 构造函数
  ///
  /// 创建一个新的请求构建器实例，并自动配置通用参数
  ///
  /// 参数:
  /// - start: Start? 请求开始回调
  /// - error: Error? 请求错误回调
  /// - success: Success? 请求成功回调
  /// - failure: Failure? 请求失败回调
  /// - complete: Complete? 请求完成回调
  /// - wlwgError: WLWGError? 网关错误回调
  /// - showLog: bool 是否显示日志
  DriverAppWLWgHttpBuilder({
    super.start,
    Error? error,
    super.success,
    Failure? failure,
    Complete? complete,
    WLWGError? wlwgError,
    bool Function(Response response)? sourceResponse,
    bool showLog = true,
  }) : super(sourceResponse: sourceResponse, wlwgError: wrapWlwgError(wlwgError), error: wrapError(error), failure: wrapFailure(failure)) {
    setAppId(BaseConfigArgs.APP_ID.toString())
        .setCookie("ws_key=${CommonChannel.a2}")
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setSimpleHead('Connection', 'keep-alive')
        .setNetworkType(//如果是回归测试环境，使用测试环境的域名
            BaseConfigArgs.isReturnTest() ? BaseConfigArgs.DEVELOP_MODE_TYPE_TEST : CommonChannel.developModeType.getNotNull)
        .setShowLog(BaseConfigArgs.isTest())
        .setUrl(getWGUrl())
        .setHttpDnsRootEnable(CommonChannel.useHttpDns)
        .setHttpDnsApiEnable(true)
        .setHost(CommonChannel.getHost())
        .setIpList(CommonChannel.httpDnsIpList ?? [])
        .setSuccessCode(1)
        .setClientVersion(CommonChannel.clientVersion ?? '')
        .setIsPostJson(true);
  }

  /// 包装失败回调
  ///
  /// 对失败回调进行包装，处理错误消息，防止溢出
  ///
  /// 参数:
  /// - failure: Failure? 原始失败回调
  ///
  /// 返回值:
  /// - Failure? 包装后的失败回调
  static Failure? wrapFailure(Failure? failure) {
    if (failure == null) {
      //兼容之前使用callback的方式
      return null;
    }
    return (BaseResponse? response) {
      if (response?.getResponseCode() == null && (response?.getResponseMessage() == null || response?.getResponseMessage() == "")) {
        //网关发生错误
        response?.setResponseMessage(NetWorkString.NETWORK_LOG_OVERFLOW);
      } else {
        response?.setResponseMessage(NetWorkString.fixOverflowChar(response.getResponseMessage() ?? ''));
      }
      failure(response);
      _handleFailureExtra(response);
    };
  }

  /// 包装错误回调
  ///
  /// 对错误回调进行包装，处理错误消息，防止溢出
  ///
  /// 参数:
  /// - error: Error? 原始错误回调
  ///
  /// 返回值:
  /// - Error? 包装后的错误回调
  static Error? wrapError(Error? error) {
    if (error == null) {
      //兼容之前使用callback的方式
      return null;
    }
    return (Response? response, String msg) {
      msg = NetWorkString.fixOverflowChar(msg);
      error(response, msg);
    };
  }

  /// 包装网关错误回调
  ///
  /// 对网关错误回调进行包装，处理登录状态失效的情况
  /// 当错误码为143时，表示登录状态失效，会自动登出
  ///
  /// 参数:
  /// - wlwgError: WLWGError? 原始网关错误回调
  ///
  /// 返回值:
  /// - WLWGError? 包装后的网关错误回调
  static WLWGError? wrapWlwgError(WLWGError? wlwgError) {
    return (WLWgErrorResponse? wlWgErrorReponse) {
      if (wlWgErrorReponse != null && 143 == wlWgErrorReponse.code) {
        print('driver app wlWgErrorReponse.code 143');
        CommonChannel.logout(promptLoginStateInvalid: true);
      }
      if (wlwgError != null) {
        wlwgError(wlWgErrorReponse);
      }
    };
  }

  /// 请求失败额外处理
  static void _handleFailureExtra(BaseResponse? res) {
    // 低版本卡控
    if (res?.getResponseCode() == 999) {
      // 获取错误信息
      String errorMessage = StringUtils.checkStringEmpty(res?.getResponseMessage());
      // 展示低版本卡控弹窗
      UpgradeUtils.showLowVersionCheckDialog(content: errorMessage);
    }
  }

  /// 设置回调
  ///
  /// 重写父类方法，使用DriverAppBaseHttpCallBack包装回调
  ///
  /// 参数:
  /// - callBack: HttpCallBack 原始回调
  ///
  /// 返回值:
  /// - WLWgHttpBuilder<WLWgResponseAndBusinessBean> 当前构建器实例
  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setCallBack(HttpCallBack callBack) {
    return super.setCallBack(DriverAppBaseHttpCallBack(callBack));
  }

  /// 设置请求路径
  ///
  /// 重写父类方法，保存路径并设置标签
  ///
  /// 参数:
  /// - path: String 请求路径
  ///
  /// 返回值:
  /// - WLWgHttpBuilder<WLWgResponseAndBusinessBean> 当前构建器实例
  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setPath(String path) {
    _UrlPath = path;
    super.setPath(path);
    return setTag(path);
  }

  /// 获取完整URL
  ///
  /// 根据当前环境类型返回对应的完整URL
  ///
  /// 返回值:
  /// - String 完整的请求URL
  @override
  getWGUrl() {
    switch (CommonChannel.developModeType) {
      case 0:
        return "https://test-proxy.jd.com/$_UrlPath";
      case 1:
        return "https://uat-proxy.jd.com/$_UrlPath";
      case 2:
      default:
        return "https://lop-proxy.jd.com/$_UrlPath";
    }
  }
}
