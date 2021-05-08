///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 14:35:13
/// FilePath: /mrd_flutter_framworks/lib/net/driverapp_builder.dart
/// Description: 
///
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
     .setCookie(
            "ws_key=${CommonChannel.a2}")
        // .setCookie(
            // "ws_key=${CommonChannel.a2};pin=${Uri.encodeFull(CommonChannel.pin)}")
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setNetworkType(CommonChannel.developModeType)
        .setSuccessCode(1)
        .setClientVersion(CommonChannel.clientVersion)
        .setIsPostJson(true)
        .mHttpParams.interceptors?.add(DriverAppLogInterceptor())
        ;
  }

  static Failure wrapFailure(Failure failure) {
    if(failure == null){//兼容之前使用callback的方式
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
    if(error == null){//兼容之前使用callback的方式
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
}
