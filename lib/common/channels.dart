part of jd.mrd_flutter_frameworks;

mixin CommonChannel {
//  static const COMMON_CHANNEL = MethodChannel("com.delivery/common_param");
static const MethodChannel COMMON_CHANNEL = const MethodChannel('mrd_flutter_framworks');
  static String pin;
  static String a2;
  static String loginName;
  static String account;

  static getCommonParams() async {
    try {
      pin = CacheUtil.instance.getPin();
      if (pin == null || pin.isEmpty) {
        pin = await COMMON_CHANNEL.invokeMethod("getPin");
        CacheUtil.instance.putPin(pin);
      }

      a2 = CacheUtil.instance.getA2();
      if (a2 == null || a2.isEmpty) {
        a2 = await COMMON_CHANNEL.invokeMethod("getA2");
        CacheUtil.instance.putA2(a2);
      }

      account = CacheUtil.instance.getAccount();
      if (account == null || account.isEmpty) {
        account = await COMMON_CHANNEL.invokeMethod("getAccount");
        CacheUtil.instance.putAccount(account);
      }

//      loginName = await COMMON_CHANNEL.invokeMethod("getLoginName");
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

static openWebViewActivity(String url, {String title = "",bool isNeedLogin = false}) async {
  try {
      dynamic result = await COMMON_CHANNEL.invokeMethod("openWebViewActivity",{'url': url, 'title': title,"isNeedLogin":isNeedLogin});
  } on PlatformException catch (e) {
    print(e.message);
  }
}
//  static onBackPress() async {
//    try {
//      await COMMON_CHANNEL.invokeMethod("onBackPress");
//    } on PlatformException catch (e) {
//      print(e.message);
//    }
//  }
//
//  static Future<String> scan() async {
//    String barcode = "";
//    try {
//      barcode = await COMMON_CHANNEL.invokeMethod("scanBarCode");
//    } on PlatformException {
//      barcode = "";
//    }
//    return barcode;
//  }
}
