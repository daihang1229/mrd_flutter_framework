part of jd.mrd_flutter_frameworks;

class DriverAppWLWgHttpBuilder extends WLWgHttpBuilder implements GWCallBack {
  DriverAppWLWgHttpBuilder() : super() {
    setGwCallBack(this);
    setAppId(BaseConfigArgs.APP_ID.toString())
        .setClient(Platform.isAndroid ? "android" : "ios")
        .setTicketType('app')
        .setNetworkType(CommonChannel.developModeType)
        .setSuccessCode(1)
        .setIsPostJson(true);
  }

  @override
  void onGWErrorCallBack(int code, String msg) {
    if (143 == code) {
      CommonChannel.logout(promptLoginStateInvalid: true);
    }
  }

  @override
  WLWgHttpBuilder<WLWgResponseAndBusinessBean> setPath(String path) {
    super.setPath(path);
    return setTag(path);
  }
}
