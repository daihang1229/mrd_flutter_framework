///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 14:35:13
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_builder.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder {
  String _UrlPath = "";

  DriverAppWLWgHttpBuilder({
    StartCall? start,
    Error? error,
    Success? success,
    Failure? failure,
    Complete? complete,
    WLWGError? wlwgError,
    bool showLog = true,
  }) : super(
            wlwgError: wrapWlwgError(wlwgError),
            start: start,
            error: wrapError(error),
            success: success,
            failure: wrapFailure(failure)) {
    setAppId(BaseConfigArgs.APP_ID.toString())
        .setCookie("ws_key=${CommonChannel.a2}")
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setSimpleHead('Connection', 'keep-alive')
        .setNetworkType(BaseConfigArgs.isReturnTest()
            ? BaseConfigArgs.DEVELOP_MODE_TYPE_TEST
            : CommonChannel.developModeType.getNotNull) //如果是回归测试环境，使用测试环境的域名
        .setShowLog(BaseConfigArgs.isTest())
        .setUrl(getWGUrl())
        .setSuccessCode(1)
        .setClientVersion(CommonChannel.clientVersion ?? '')
        .setIsPostJson(true);

    // if (showLog) builder.mHttpParams.interceptors.add(DriverAppLogInterceptor());
  }

  static Failure? wrapFailure(Failure? failure) {
    if (failure == null) {
      //兼容之前使用callback的方式
      return null;
    }
    return (BaseResponse? response) {
      if (response?.getResponseCode() == null &&
          (response?.getResponseMessage() == null ||
              response?.getResponseMessage() == "")) {
        //网关发生错误
        response?.setResponseMessage(NetWorkString.NETWORK_LOG_OVERFLOW);
      } else {
        response?.setResponseMessage(
            NetWorkString.fixOverflowChar(response.getResponseMessage() ?? ''));
      }
      failure(response);
    };
  }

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

  static WLWGError? wrapWlwgError(WLWGError? wlwgError) {
    return (WLWgErrorResponse? wlWgErrorReponse) {
      if (wlWgErrorReponse != null && 143 == wlWgErrorReponse.code) {
        CommonChannel.logout(promptLoginStateInvalid: true);
      }
      if (wlwgError != null) {
        wlwgError(wlWgErrorReponse);
      }
    };
  }

  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setCallBack(
      HttpCallBack callBack) {
    return super.setCallBack(DriverAppBaseHttpCallBack(callBack));
  }

  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setPath(String path) {
    _UrlPath = path;
    super.setPath(path);
    return setTag(path);
  }

  getWGUrl() {
    switch (CommonChannel.developModeType) {
      case 0:
        return "https://test-proxy.jd.com/" + _UrlPath;
      case 1:
        return "https://uat-proxy.jd.com/" + _UrlPath;
      case 2:
      default:
        return "https://lop-proxy.jd.com/" + _UrlPath;
    }
  }
}
