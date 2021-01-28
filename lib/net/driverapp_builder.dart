part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder {
  DriverAppWLWgHttpBuilder(
      {StartCall start,
      Error error,
      Success success,
      Failure failure,
      Complete complete,
      WLWGError wlwgError})
      : super(
            wlwgError: wrapWlwgError(wlwgError),
            start: start,
            error: wrapError(error),
            success: success,
            failure: wrapFailure(failure)) {
    setAppId(BaseConfigArgs.APP_ID.toString())
        .setCookie("ws_key=${CommonChannel.a2}")
        // .setCookie(
        // "ws_key=${CommonChannel.a2};pin=${Uri.encodeFull(CommonChannel.pin)}")
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setNetworkType(CommonChannel.developModeType)
        .setShowLog(true)
        .setSuccessCode(1)
        .setUrl(getWGUrl())
        .setClientVersion(CommonChannel.clientVersion)
        .setIsPostJson(true);
    print("#########当前请求的url：" + getWGUrl());
    print("#########当前请求的A2：" + CommonChannel.a2);
  }

  static Failure wrapFailure(Failure failure) {
    if (failure == null) {
      //兼容之前使用callback的方式
      return null;
    }
    return (BaseResponse response) {
      if (failure != null) {
        if (response.getResponseCode() == null &&
            (response.getResponseMessage() == null ||
                response.getResponseMessage() == "")) {
          //网关发生错误
          response.setResponseMessage(NetWorkString.NETWORK_LOG_OVERFLOW);
        }
        failure(response);
      }
    };
  }

  static Error wrapError(Error error) {
    if (error == null) {
      //兼容之前使用callback的方式
      return null;
    }
    return (StringResponse response, String msg) {
      if (error != null) {
        msg = NetWorkString.fixOverflowChar(msg);
        error(response, msg);
      }
    };
  }

  static WLWGError wrapWlwgError(WLWGError wlwgError) {
    return (WLWgErrorReponse wlWgErrorReponse) {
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
    super.setPath(path);
    return setTag(path);
  }

  getWGUrl() {
    switch (CommonChannel.developModeType) {
      case 0:
        return "http://test-proxy.jd.com/";
      case 1:
        return "https://uat-proxy.jd.com/";
      case 2:
      default:
        return "https://lop-proxy.jd.com/";
    }
  }
}
