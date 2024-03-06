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

enum WXMiniProgramType {
  release, // 0 正式版
  test, // 1 开发版
  preview, //2 体验版
}

mixin CommonChannel {
  static const MethodChannel COMMON_CHANNEL = MethodChannel('mrd_flutter_framworks');
  static const EventChannel COMMON_EVENT = EventChannel('plugins.flutter.io/mrd_flutter_framworks_event');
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
      platformCallBackSet();
      developModeType = CacheUtil.instance.getDevelopModeType();
      if (developModeType == null) {
        developModeType = await COMMON_CHANNEL.invokeMethod("getDevelopModeType");
        CacheUtil.instance.putCache(CacheUtil.developModeType, developModeType);
      }
      pin = CacheUtil.instance.getPin();
      if (pin.getNotNull.isEmpty) {
        // if (developModeType == BaseConfigArgs.DEVELOP_MODE_TYPE_TEST ||
        //         developModeType == BaseConfigArgs.DEVELOP_MODE_TYPE_RETURN_TEST //回归和测试都穿真实的pin
        //     ) {
        //   pin = await COMMON_CHANNEL.invokeMethod("getPin");
        // } else {
        pin = await COMMON_CHANNEL.invokeMethod("getVirtualPin");
        // }
        CacheUtil.instance.putCache(CacheUtil.pinKey, pin);
      }

      a2 = CacheUtil.instance.getA2();
      if (a2.getNotNull.isEmpty) {
        a2 = await COMMON_CHANNEL.invokeMethod("getA2");
        CacheUtil.instance.putCache(CacheUtil.a2Key, a2);
      }

      account = CacheUtil.instance.getAccount();
      if (account.getNotNull.isEmpty) {
        account = await COMMON_CHANNEL.invokeMethod("getAccount");
        CacheUtil.instance.putCache(CacheUtil.accountKey, account);
      }

      truthPin = CacheUtil.instance.getTruthPin();
      if (truthPin.getNotNull.isEmpty) {
        truthPin = await COMMON_CHANNEL.invokeMethod("getPin");
        CacheUtil.instance.putCache(CacheUtil.truthPinKey, truthPin);
      }

      personinfo = CacheUtil.instance.getPersoninfo();
      if (personinfo.getNotNull.isEmpty) {
        personinfo = await COMMON_CHANNEL.invokeMethod("getpersoninfo");
        CacheUtil.instance.putCache(CacheUtil.personInfo, personinfo);
      }

      filesPath = CacheUtil.instance.getFilesPath();
      if (filesPath == null || filesPath.getNotNull.isEmpty) {
        filesPath = await COMMON_CHANNEL.invokeMethod("getFilesPath");
        CacheUtil.instance.putCache(CacheUtil.filesPath, filesPath);
      }

      clientVersion = CacheUtil.instance.getVersionName();
      if (clientVersion.getNotNull.isEmpty) {
        if (Platform.isAndroid) {
          clientVersion = await COMMON_CHANNEL.invokeMethod("getVersionName");
        } else {
          PackageInfo pi = await PackageInfo.fromPlatform();
          clientVersion = pi.version;
        }
        CacheUtil.instance.putCache(CacheUtil.versionName, clientVersion);
      }

      bool _isDebug = false;
      assert(_isDebug = true); //只在debug模式下有效，debug模式下降_isDebug赋值成true啦

      //线上环境且不为debug模式，不打日志
      Logger.init(online: developModeType == 2 && !_isDebug);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

//await router("",{'router_action':"",'''url': url, 'title': title, "isNeedLogin": isNeedLogin,"isShowDisclaimer": isShowDisclaimer});

  static openWebViewActivity(String url,
      {String title = "",
      bool needNav = true,
      bool isNeedLogin = false,
      bool isShowDisclaimer = false,
      String pageId = ""}) async {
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

  static requestPermissionNoExplain() async {
    try {
      logI('requestPermissionNoExplain 获取权限请求', isCallSuper: true);
      if (Platform.isAndroid) {
        await COMMON_CHANNEL.invokeMethod("requestPermissionNoExplain");
      }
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

  static requestLocationPermission() async {
    try {
      logI('requestLocationPermission 获取权限请求', isCallSuper: true);
      if (Platform.isAndroid) {
        await COMMON_CHANNEL.invokeMethod("requestLocationPermission");
      }
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static requestPhoneStatePermission() async {
    try {
      logI('requestPhoneStatePermission 获取权限请求', isCallSuper: true);
      if (Platform.isAndroid) {
        await COMMON_CHANNEL.invokeMethod("requestPhoneStatePermission");
      }
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static router(String action, {Map<String, dynamic>? args}) async {
    try {
      args ??= {};
      args["router_action"] = action;
      logI('打开原生页面router：$args', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("router", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static track(
    String trackEventKey, {
    String? pageName,
    Map<String, dynamic>? args,
  }) async {
    try {
      args ??= {};
      args["track_event_key"] = trackEventKey;
      args["page_name"] = pageName ?? "individual_driver";
      await COMMON_CHANNEL.invokeMethod("track", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static trackCustom(
    String trackEventKey, {
    String? pageName,
    Map<String, String>? args,
  }) async {
    try {
      args ??= {};
      args["track_event_key"] = trackEventKey;
      args["page_name"] = pageName ?? "individual_driver";
      await COMMON_CHANNEL.invokeMethod("trackCustom", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static weChatShareWebpageUrl(String webpageUrl,
      {String title = '',
      String description = '',
      String mediaTagName = '',
      WXScene scene = WXScene.WXSceneSession}) async {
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
      await COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid});
    } on PlatformException catch (e) {
      logE(e.message);
    }
    return result;
  }

  static StreamSubscription listenEvent(void Function(EventSinkBean event) onData,
      {Function? onError, void Function()? onDone, bool? cancelOnError}) {
    return COMMON_EVENT.receiveBroadcastStream().listen((dynamic data) {
      String origin = data as String;
      Map<String, dynamic> map = json.decode(origin);
      onData(EventSinkBean.fromJson(map));
    }, onError: onError);
  }

  /////运单号
  //                 String shippingNoteNumber = call.argument("shippingNoteNumber");
  //                 //运单规划的起点位置行政区
  //                 //划代码（到区县级），调用
  //                 //start/stop/pause/restart 时必
  //                 //填，调用 send 非必填
  //                 String startCountrySubdivisionCode = call.argument("startCountrySubdivisionCode");
  //                 //运单规划的到达位置行政区
  //                 //划代码（到区县级），调用
  //                 //start/stop/pause/restart 时必
  //                 //填，调用 send 非必填
  //                 String endCountrySubdivisionCode = call.argument("endCountrySubdivisionCode");
  //                 //运单规划的起点位置经度，
  //                 //调用 start/stop/pause/restart
  //                 //时必填，调用 send 非必
  //                 //填，WGS-84 坐标系
  //                 Double startLongitude = call.argument("startLongitude");
  //                 //运单规划的起点位置纬度，
  //                 //调用 start/stop/pause/restart
  //                 //时必填，调用 send 非必
  //                 //填，WGS-84 坐标系
  //                 Double startLatitude = call.argument("startLatitude");
  //                 //运单规划的到达位置经度，
  //                 //调用 start/stop/pause/restart
  //                 //时必填，调用 send 非必
  //                 //填，WGS-84 坐标系
  //                 Double endLongitude = call.argument("endLongitude");
  //                 //运单规划的到达位置纬度，
  //                 //调用 start/stop/pause/restart
  //                 //时必填，调用 send 非必
  //                 //填，WGS-84 坐标系
  //                 Double endLatitude = call.argument("endLatitude");
  //                 //运单规划的起点地址文字描
  //                 //述，调用
  //                 //start/stop/pause/restart 时必
  //                 //填，调用 send 非必填
  //                 String startLocationText = call.argument("startLocationText");
  //                 //运单规划的到达地址文字描
  //                 //述，调用
  //                 //start/stop/pause/restart 时必
  //                 //填，调用 send 非必填
  //                 String endLocationText = call.argument("endLocationText");
  static Future startUploadLocation(
      int platformType,
      String vehicleNumber,
      String driverName,
      String shippingNoteNumber,
      String startCountrySubdivisionCode,
      String endCountrySubdivisionCode,
      double startLongitude,
      double startLatitude,
      double endLongitude,
      double endLatitude,
      String startLocationText,
      String endLocationText) {
    return COMMON_CHANNEL.invokeMethod('startUploadLocation', {
      'platformType': platformType,
      'vehicleNumber': vehicleNumber,
      'driverName': driverName,
      'shippingNoteNumber': shippingNoteNumber,
      'startCountrySubdivisionCode': startCountrySubdivisionCode,
      'endCountrySubdivisionCode': endCountrySubdivisionCode,
      'startLongitude': startLongitude,
      'startLatitude': startLatitude,
      'endLongitude': endLongitude,
      'endLatitude': endLatitude,
      'startLocationText': startLocationText,
      'endLocationText': endLocationText
    });
  }

  static Future stopUploadLocation(
      int platformType,
      String vehicleNumber,
      String driverName,
      String shippingNoteNumber,
      String startCountrySubdivisionCode,
      String endCountrySubdivisionCode,
      double startLongitude,
      double startLatitude,
      double endLongitude,
      double endLatitude,
      String startLocationText,
      String endLocationText) {
    return COMMON_CHANNEL.invokeMethod('stopUploadLocation', {
      'platformType': platformType,
      'vehicleNumber': vehicleNumber,
      'driverName': driverName,
      'shippingNoteNumber': shippingNoteNumber,
      'startCountrySubdivisionCode': startCountrySubdivisionCode,
      'endCountrySubdivisionCode': endCountrySubdivisionCode,
      'startLongitude': startLongitude,
      'startLatitude': startLatitude,
      'endLongitude': endLongitude,
      'endLatitude': endLatitude,
      'startLocationText': startLocationText,
      'endLocationText': endLocationText
    });
  }

  static Future isShowMenuAutoStartGuide() async {
    bool result = false;
    try {
      result = await COMMON_CHANNEL.invokeMethod("isShowMenuAutoStartGuide");
    } on PlatformException catch (e) {
      logE(e.message);
    }
    return result;
  }

  static setShowedMenuAutoStartGuide() async {
    try {
      await COMMON_CHANNEL.invokeMethod("setShowedMenuAutoStartGuide");
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 缺少后台定位权限
  static Future lackBgLocationPermission() async {
    bool result = false;
    try {
      result = await COMMON_CHANNEL.invokeMethod("lackBgLocationPermission");
    } on PlatformException catch (e) {
      logE(e.message);
    }
    return result;
  }

  static Future isShowSendCarAutoStartGuide() async {
    bool result = false;
    try {
      result = await COMMON_CHANNEL.invokeMethod("isShowSendCarAutoStartGuide");
    } on PlatformException catch (e) {
      logE(e.message);
    }
    return result;
  }

  static setShowedSendCarAutoStartGuide() async {
    try {
      await COMMON_CHANNEL.invokeMethod("setShowedSendCarAutoStartGuide");
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  static bool _platformCallbackInited = false;

  //原生调用flutter
  static void platformCallBackSet() {
    if (_platformCallbackInited) {
      return;
    }
    _platformCallbackInited = true;
    COMMON_CHANNEL.setMethodCallHandler((call) async {
      String? callMethod = call.method;
      if (callMethod.isEmpty) {
        return;
      }
      NativeCallFlutterEvent event = NativeCallFlutterEvent(data: call);
      EventBusUtil.getInstance().fire(event);
    });
  }

  static openWXMiniProgram({required String userName, required String path, required WXMiniProgramType type}) async {
    try {
      Map<String, dynamic> args = {
        "userName": userName,
        "path": path,
        "miniprogramType": type.index,
      };
      await COMMON_CHANNEL.invokeMethod("openWXMiniProgram", args);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }
}
