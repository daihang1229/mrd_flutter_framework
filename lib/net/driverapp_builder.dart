part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder {

  DriverAppWLWgHttpBuilder(
      {StartCall start,
        Error error,
        Success success,
        Failure failure,
        Complete complete,}) : super(wlwgError:onGWErrorCallBack,start:start,error:error,success:success,failure:failure) {
    setAppId(BaseConfigArgs.APP_ID.toString())
        .setCookie(
        "ws_key=${CommonChannel.a2};pin=${Uri.encodeFull(CommonChannel.pin)}")
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setNetworkType(CommonChannel.developModeType)
        .setShowLog(BaseConfigArgs.isTest())
        .setSuccessCode(1)
        .setClientVersion(CommonChannel.clientVersion)
        .setIsPostJson(true);
  }


  static void onGWErrorCallBack(WLWgErrorReponse wlWgErrorReponse) {
    if (wlWgErrorReponse  != null && 143 == wlWgErrorReponse.code) {
      CommonChannel.logout(promptLoginStateInvalid: true);
    }
  }

  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setCallBack(HttpCallBack callBack) {
    return super.setCallBack(DriverAppBaseHttpCallBack(callBack));
  }

  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setPath(String path) {
    super.setPath(path);
    return setTag(path);
  }
}
