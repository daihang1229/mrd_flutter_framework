///
/// Author: liyanjun43@jd.com
/// Date: 2021-02-02 17:24:22
/// FilePath: /mrd_flutter_framworks/lib/common/channels.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

enum WXScene {
  WXSceneSession, // 0,   /**< 聊天界面    */
  WXSceneTimeline, // 1,   /**< 朋友圈     */
  WXSceneFavorite, // 2,   /**< 收藏       */
  WXSceneSpecifiedSession, // 3,   /**< 指定联系人  */
  WXSceneState, // 4,   /**< 状态  */
}
mixin CommonChannel {
  static const MethodChannel COMMON_CHANNEL = const MethodChannel('mrd_flutter_framworks');
  static const EventChannel COMMON_EVENT = const EventChannel('plugins.flutter.io/mrd_flutter_framworks_event');
  static String? pin;
  static String? truthPin;
  static String? a2;
  static String? account;
  static int? developModeType;
  static String? clientVersion;
  static String? filesPath;
  static Map<dynamic, dynamic>? personinfo;

  static initCommonParams() async {
    //在这里同步日志初始化
    try {
      developModeType = CacheUtil.instance.getDevelopModeType();
      if (developModeType == null) {
        developModeType = await COMMON_CHANNEL.invokeMethod("getDevelopModeType");
        CacheUtil.instance.putCache(CacheUtil.DEVELOP_MODE_TYPE, developModeType);
      }
      pin = CacheUtil.instance.getPin();
      if (pin.getNotNull.isEmpty) {
        if (developModeType == BaseConfigArgs.DEVELOP_MODE_TYPE_TEST ||
                developModeType == BaseConfigArgs.DEVELOP_MODE_TYPE_RETURN_TEST //回归和测试都穿真实的pin
            ) {
          pin = await COMMON_CHANNEL.invokeMethod("getPin");
        } else {
          pin = await COMMON_CHANNEL.invokeMethod("getVirtualPin");
        }
        CacheUtil.instance.putCache(CacheUtil.PIN_KEY, pin);
      }

      a2 = CacheUtil.instance.getA2();
      if (a2.getNotNull.isEmpty) {
        a2 = await COMMON_CHANNEL.invokeMethod("getA2");
        CacheUtil.instance.putCache(CacheUtil.A2_KEY, a2);
      }

      account = CacheUtil.instance.getAccount();
      if (account.getNotNull.isEmpty) {
        account = await COMMON_CHANNEL.invokeMethod("getAccount");
        CacheUtil.instance.putCache(CacheUtil.ACCOUNT_KEY, account);
      }

      truthPin = CacheUtil.instance.getTruthPin();
      if (truthPin.getNotNull.isEmpty) {
        truthPin = await COMMON_CHANNEL.invokeMethod("getPin");
        CacheUtil.instance.putCache(CacheUtil.TRUTH_PIN_KEY, truthPin);
      }

      personinfo = CacheUtil.instance.getPersoninfo();
      if (personinfo.getNotNull.isEmpty) {
        personinfo = await COMMON_CHANNEL.invokeMethod("getpersoninfo");
        CacheUtil.instance.putCache(CacheUtil.PERSONINFO, personinfo);
      }

      filesPath = CacheUtil.instance.getFilesPath();
      if (filesPath == null || filesPath.getNotNull.isEmpty) {
        filesPath = await COMMON_CHANNEL.invokeMethod("getFilesPath");
        CacheUtil.instance.putCache(CacheUtil.FILES_PATH, filesPath);
      }

      clientVersion = CacheUtil.instance.getVersionName();
      if (clientVersion.getNotNull.isEmpty) {
        if (Platform.isAndroid) {
          clientVersion = await COMMON_CHANNEL.invokeMethod("getVersionName");
        } else {
          PackageInfo pi = await PackageInfo.fromPlatform();
          clientVersion = pi.version;
        }
        CacheUtil.instance.putCache(CacheUtil.VERSION_NAME, clientVersion);
      }

      JpatLogger.initialize(
        //app名称
        '京驿货车',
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
        callback: LogCallback(),
      );
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

//await router("",{'router_action':"",'''url': url, 'title': title, "isNeedLogin": isNeedLogin,"isShowDisclaimer": isShowDisclaimer});

  static openWebViewActivity(String url,
      {String title = "", bool needNav = true, bool isNeedLogin = false, bool isShowDisclaimer = false, String pageId = ""}) async {
    Map<String, dynamic> args = {
      'url': url,
      'title': title,
      "isNeedLogin": isNeedLogin,
      "needNav": needNav,
      "isShowDisclaimer": isShowDisclaimer,
      "pageId": pageId
    };
    logI('打开webview：$args', isCallSuper: true);
    await router("com.jd.mrd.action.individual.driver.COMMON_JDWEBVIEW", args: args);
  }

  static openFeedback({String imagePath = ''}) async {
    try {
      logI('打开意见反馈', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("openFeedback", {'imagePath': imagePath});
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static requestPermission() async {
    try {
      logI('requestPermission 获取权限请求', isCallSuper: true);
      if (Platform.isAndroid) {
        await COMMON_CHANNEL.invokeMethod("requestPermission");
      }
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static router(String action, {Map<String, dynamic>? args}) async {
    try {
      if (args == null) {
        args = {};
      }
      args["router_action"] = action;
      logI('打开原生页面router：$args', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("router", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  @Deprecated('''兼容子午线和奇点时老埋点id方法，新的埋点请用trackNew方法。
区别是trackNew方法两个平台的id是一样的，track方法两个平台id不一样，奇点中间会多一个|''')
  static track(
    String trackEventKey, {
    required String pageName,
    Map<String, dynamic>? args,
  }) async {
    try {
      if (args == null) {
        args = {};
      }
      args["track_event_key"] = trackEventKey;
      args["pageName"] = pageName;
      await COMMON_CHANNEL.invokeMethod("track", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static trackNew(
    String trackEventKey, {
    required String pageName,
    Map<String, dynamic>? args,
  }) async {
    try {
      if (args == null) {
        args = {};
      }
      args["track_event_key"] = trackEventKey;
      args["pageName"] = pageName;
      await COMMON_CHANNEL.invokeMethod("trackNew", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  @Deprecated('''兼容子午线和奇点时老埋点id方法，新的埋点请用trackCustomNew方法。
区别是trackCustomNew方法两个平台的id是一样的，track方法两个平台id不一样，奇点中间会多一个|''')
  static trackCustom(
    String trackEventKey, {
    required String pageName,
    Map<String, String>? args,
  }) async {
    try {
      if (args == null) {
        args = {};
      }
      args["track_event_key"] = trackEventKey;
      args["pageName"] = pageName;
      await COMMON_CHANNEL.invokeMethod("trackCustom", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static trackCustomNew(
    String trackEventKey, {
    required String pageName,
    Map<String, String>? args,
  }) async {
    try {
      if (args == null) {
        args = {};
      }
      args["track_event_key"] = trackEventKey;
      args["pageName"] = pageName;
      await COMMON_CHANNEL.invokeMethod("trackCustomNew", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static weChatShareWebpageUrl(String webpageUrl,
      {String title = '', String description = '', String mediaTagName = '', WXScene scene = WXScene.WXSceneSession}) async {
    try {
      Map<String, dynamic> args = {
        "webpageUrl": webpageUrl,
        "title": title,
        "description": description,
        "mediaTagName": mediaTagName,
        "scene": scene.index.toString(),
      };
      await COMMON_CHANNEL.invokeMethod("weChatShareWebpageUrl", args);
    } on PlatformException catch (e) {
      logE(e.message);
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
      await COMMON_CHANNEL.invokeMethod(startOrEnd == 1 ? "trackBeginPage" : "trackEndPage", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static speak(String text, String businessCode) async {
    try {
      Map<String, dynamic> args = {};
      args["text"] = text;
      args["businessCode"] = businessCode;
      logI('speak 播放语音：$args', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("speak", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static speakStop() async {
    try {
      logI('speakStop 播放语音停止', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("speakStop", {});
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static Future logout({bool promptLoginStateInvalid = false}) async {
    bool result = false;
    try {
      logI('logout 登录退出', isCallSuper: true);
      result = await COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid});
    } on PlatformException catch (e) {
      logE(e.message);
    }
    return result;
  }

  static StreamSubscription listenEvent(void onData(EventSinkBean event), {Function? onError, void onDone()?, bool? cancelOnError}) {
    return COMMON_EVENT.receiveBroadcastStream().listen((dynamic data) {
      String origin = data as String;
      Map<String, dynamic> map = json.decode(origin);
      onData(EventSinkBean.fromJson(map));
    }, onError: onError);
  }
}
