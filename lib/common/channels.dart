part of jd.mrd_flutter_frameworks;

mixin CommonChannel {
//  static const COMMON_CHANNEL = MethodChannel("com.delivery/common_param");
  static const int DEVELOP_MODE_TEST_TYPE = 0;
  static const MethodChannel COMMON_CHANNEL = const MethodChannel('mrd_flutter_framworks');
  static const MethodChannel OLD_COMMON_CHANNEL = const MethodChannel('com.delivery/common_param');

// static const EventChannel COMMON_EVENT = const EventChannel('plugins.flutter.io/mrd_flutter_framworks_event');
  static String pin;
  static String truthPin;
  static String a2;
  static String account;
  static int developModeType;
  static String clientVersion;
  static String carrierCode;
  static String carrierName;
  static String filesPath;
  static Map<dynamic, dynamic> personinfo;
  static String accountName;

  static initCommonParams() async {
    try {
      developModeType = CacheUtil.instance.getDevelopModeType();
      if (developModeType == null) {
        developModeType = await COMMON_CHANNEL.invokeMethod("getDevelopModeType");
        CacheUtil.instance.putCache(CacheUtil.DEVELOP_MODE_TYPE, developModeType);
      }
      pin = CacheUtil.instance.getPin();
      if (pin == null || pin.isEmpty) {
        pin = await COMMON_CHANNEL.invokeMethod("getPin");

        CacheUtil.instance.putCache(CacheUtil.PIN_KEY, pin);
      }

      a2 = CacheUtil.instance.getA2();
      if (a2 == null || a2.isEmpty) {
        a2 = await COMMON_CHANNEL.invokeMethod("getA2");
        CacheUtil.instance.putCache(CacheUtil.A2_KEY, a2);
      }

      account = CacheUtil.instance.getAccount();
      if (account == null || account.isEmpty) {
        account = await COMMON_CHANNEL.invokeMethod("getAccount");
        CacheUtil.instance.putCache(CacheUtil.ACCOUNT_KEY, account);
      }

      PackageInfo pi = await PackageInfo.fromPlatform();
      clientVersion = pi?.version;

      truthPin = CacheUtil.instance.getTruthPin();
      if (truthPin == null || truthPin.isEmpty) {
        truthPin = await COMMON_CHANNEL.invokeMethod("getPin");
        CacheUtil.instance.putCache(CacheUtil.TRUTH_PIN_KEY, truthPin);
      }

      //  personinfo = CacheUtil.instance.getPersoninfo();
      // if (personinfo == null || personinfo.isEmpty) {
      //   personinfo = await COMMON_CHANNEL.invokeMethod("getpersoninfo");
      //   CacheUtil.instance.putCache(CacheUtil.PERSONINFO,personinfo);
      // }

      carrierCode = CacheUtil.instance.getCarrierCode();
      if (carrierCode == null || carrierCode.isEmpty) {
        carrierCode = await COMMON_CHANNEL.invokeMethod("getCarrierCode");
        CacheUtil.instance.putCarrierCode(carrierCode);
      }
      carrierName = CacheUtil.instance.getCarrierName();
      if (carrierName == null || carrierName.isEmpty) {
        carrierName = await COMMON_CHANNEL.invokeMethod("getCarrierName");
        CacheUtil.instance.putCarrierName(carrierName);
      }

      filesPath = CacheUtil.instance.getFilesPath();
      if (filesPath == null || filesPath.isEmpty) {
        filesPath = await COMMON_CHANNEL.invokeMethod("getFilesPath");
        CacheUtil.instance.putCache(CacheUtil.FILES_PATH, filesPath);
      }
      accountName = CacheUtil.instance.getAccountName();
      if (accountName?.isNotEmpty != true) {
        accountName = await COMMON_CHANNEL.invokeMethod("getAccountName");
        CacheUtil.instance.putAccountName(accountName);
      }

      JpatLogger.initialize(
        //app名称
        '京管家',
        //是否禁用
        disableLog: false,
        //隐藏前后分割线
        hideFlag: false,
        //隐藏 Tag，仅打印日志
        hideTag: false,
        //是否线上环境
        online: developModeType == 2,
        //最长字符后换行，默认是1000
        maxLength: 1000,
        //日志的回调
        // callback: LogCallback(),
      );
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

//await router("",{'router_action':"",'''url': url, 'title': title, "isNeedLogin": isNeedLogin,"isShowDisclaimer": isShowDisclaimer});

  static openWebViewActivity(String url, {String title = "", bool isNeedLogin = false, bool isShowDisclaimer = false, String pageId = ""}) async {
    Map<String, dynamic> args = {'url': url, 'title': title, "isNeedLogin": isNeedLogin, "isShowDisclaimer": isShowDisclaimer, "pageId": pageId};
    await router("com.jd.mrd.action.individual.driver.COMMON_JDWEBVIEW", args: args);
  }

  static openFeedback() async {
    try {
      dynamic result = await COMMON_CHANNEL.invokeMethod("openFeedback");
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static router(String action, {Map<String, dynamic> args}) async {
    try {
      if (args == null) {
        args = {};
      }
      args["router_action"] = action;
      dynamic result = await COMMON_CHANNEL.invokeMethod("router", args);
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static track(String trackEventKey, {Map<String, dynamic> args}) async {
    try {
      if (args == null) {
        args = {};
      }
      args["track_event_key"] = trackEventKey;
      dynamic result = await COMMON_CHANNEL.invokeMethod("track", args);
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static trackBeginPage(String pageName) async {
    await _trackPage(pageName, 1);
  }

  static trackEndPage(String pageName) async {
    await _trackPage(pageName, 2);
  }

  static _trackPage(String pageName, int startOrEnd) async {
    try {
      Map<String, dynamic> args = {};
      args["page_name"] = pageName;
      dynamic result = await COMMON_CHANNEL.invokeMethod(startOrEnd == 1 ? "trackBeginPage" : "trackEndPage", args);
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static speak(String text, String businessCode) async {
    try {
      Map<String, dynamic> args = {};
      args["text"] = text;
      args["businessCode"] = businessCode;
      dynamic result = await COMMON_CHANNEL.invokeMethod("speak", args);
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static speakStop() async {
    try {
      dynamic result = await COMMON_CHANNEL.invokeMethod("speakStop", {});
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static Future logout({bool promptLoginStateInvalid = false}) async {
    bool result = false;
    try {
      result = await COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid});
    } on PlatformException catch (e) {
      print(e.message);
    }
    return result;
  }

  static putCommonLineJson(String json) async {
    try {
      dynamic result = await COMMON_CHANNEL.invokeMethod("putCommonLineJson", <String, String>{"json": json});
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static Future<String> getCommonLineJson() async {
    try {
      String result = await COMMON_CHANNEL.invokeMethod("getCommonLineJson");
      return result;
    } on PlatformException catch (e) {
      print(e.message);
      return '';
    }
  }

  static Future<String> getUserRoleListJson() async {
    try {
      String result = await COMMON_CHANNEL.invokeMethod("getUserRoleListJson");
      return result;
    } on PlatformException catch (e) {
      print(e.message);
      return '';
    }
  }

  static changeUserRole(int roleCode) async {
    try {
      dynamic result = await COMMON_CHANNEL.invokeMethod("changeUserRole", <String, int>{"roleCode": roleCode});
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  static Future<String> getCid() {
    return getParams<String>("getCid", defaultValue: "default_cid");
  }

  static Future<T> getParams<T>(String methodName, {T defaultValue}) async {
    T value;
    try {
      value = await OLD_COMMON_CHANNEL.invokeMethod(methodName);
    } on PlatformException {}

    if (value is String) {
      String stringValue = value as String;
      value = (stringValue == null || stringValue.length == 0) ? defaultValue : stringValue as T;
    } else {
      value ??= defaultValue;
    }

    return value;
  }

  static Future<String> scan() async {
    String barcode = "";
    try {
      barcode = await OLD_COMMON_CHANNEL.invokeMethod("scanBarCode");
    } on PlatformException {}
    return barcode;
  }

  static toExceptionRegister() async {
    try {
      OLD_COMMON_CHANNEL.invokeMethod("toExceptionRegister");
    } on PlatformException {}
  }

  static Future<String> getUserSiteCode() async {
    String barcode = "";
    try {
      barcode = await COMMON_CHANNEL.invokeMethod("getUserSiteCode");
    } on PlatformException {}
    return barcode;
  }

  static sendBossPackaging(String json) async {
    try {
      COMMON_CHANNEL.invokeMethod("sendBossPackaging", <String, String>{"result": json});
    } on PlatformException {}
  }

  static Future<String> getOrgList() async {
    String barcode = "";
    try {
      barcode = await COMMON_CHANNEL.invokeMethod("getOrgList");
    } on PlatformException {}
    return barcode;
  }

  static sendVehicleCaseInfo(String json) async {
    try {
      COMMON_CHANNEL.invokeMethod("sendVehicleCaseInfo", <String, String>{"result": json});
    } on PlatformException {}
  }

  static callPhone(String phoneNo) async {
    try {
      COMMON_CHANNEL.invokeMethod("callPhone", <String, String>{"result": phoneNo});
    } on PlatformException {}
  }

// static StreamSubscription listenEvent(void onData(EventSinkBean event),
//     {Function onError, void onDone(), bool cancelOnError}) {
//   return COMMON_EVENT
//       .receiveBroadcastStream()
//       .listen((dynamic data) {
//     String origin = data as String;
//     Map map = json.decode(origin);
//     onData(EventSinkBean.fromJson(map));
//   }, onError: onError);
// }
}
