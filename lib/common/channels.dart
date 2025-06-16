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

  static int? appId;
  static String? pin;
  static String? truthPin;
  static String? a2;
  static String? account;
  static int? developModeType;
  static String? clientVersion;
  static String? clientBuild;
  static String? filesPath;
  static String? carrierCode;
  static String? carrierName;
  static String? accountName;
  static Map<dynamic, dynamic>? personinfo;
  static int returnTest = 0; //0 不是回归 1 是回归测试
  static String? deviceId;
  static String? encodePin;

  static initCommonParams() async {
    bool isDev = false;
    try {
      platformCallBackSet();

      pin = await getPin();
      a2 = await getA2();
      account = await getAccount();
      truthPin = pin;
      developModeType = await getDevelopModeType();
      returnTest = await getReturnTest();

      PackageInfo pi = await PackageInfo.fromPlatform();
      clientVersion = pi.version;
      clientBuild = pi.buildNumber;

      carrierCode = await getCarrierCode();
      carrierName = await getCarrierName();

      filesPath = await getFilesPath();
      accountName = await getAccountName();
      deviceId = await getDeviceId();
      encodePin = Uri.encodeFull(pin ?? '');
      //线上环境且不为debug模式，不打日志
      Logger.init(online: developModeType == 2 && !isDev);
      JpatLogger.initialize(
        //app名称
        pi.appName,
        //是否禁用
        disableLog: !isDev,
        //隐藏前后分割线
        hideFlag: !isDev,
        //隐藏 Tag，仅打印日志
        hideTag: !isDev,
        //是否线上环境
        online: developModeType == 2,
        //最长字符后换行，默认是1000
        maxLength: 1000,
        //日志的回调
        // callback: LogCallback(),
      );
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 添加初始化personInfo方法，如需要使用方在Flutter工程初始化后自己调用。initCommonParams只初始化公共属性
  static initPersonInfo() async {
    personinfo = await getPersonInfo();
  }

  /// 京驿获取司机信息
  static Future<Map<dynamic, dynamic>?> getPersonInfo() {
    return getNativePersonInfo();
  }

  /// 获取定位信息
  static Future<Map<dynamic, dynamic>?> requestLocation() {
    return requestNativeLocation();
  }

  static void clickTrack(String trackEventKey, String pageName, {Map<String, dynamic>? args}) {
    return nativeTrack(trackEventKey, pageName, arguments: args);
  }

  static openWebViewActivity(String url,
      {String title = "",
      bool needNav = true,
      bool isNeedLogin = false,
      bool needUpdateUA = false,
      bool isShowDisclaimer = false,
      String pageId = ""}) async {
    Map<String, dynamic> args = {
      'url': url,
      'title': title,
      "isNeedLogin": isNeedLogin,
      "needUpdateUA": needUpdateUA,
      "needNav": needNav,
      "isShowDisclaimer": isShowDisclaimer,
      "pageId": pageId
    };
    logI('打开webview：$args', isCallSuper: true);
    await router("com.jd.mrd.action.individual.driver.COMMON_JDWEBVIEW", args: args);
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

  static StreamSubscription listenEvent(void Function(EventSinkBean event) onData,
      {Function? onError, void Function()? onDone, bool? cancelOnError}) {
    return COMMON_EVENT.receiveBroadcastStream().listen((dynamic data) {
      String origin = data as String;
      Map<String, dynamic> map = json.decode(origin);
      onData(EventSinkBean.fromJson(map));
    }, onError: onError);
  }

  static void track(String trackEventKey, {Map<String, dynamic>? args, String? pageName}) {
    return nativeTrack(trackEventKey, pageName ?? 'click_page', arguments: args);
  }

  static trackBeginPage(String pageName, {Map<String, dynamic>? arguments}) async {
    trackPage(pageName, 'trackBeginPage', arguments: arguments);
  }

  static trackEndPage(String pageName, {Map<String, dynamic>? arguments}) async {
    trackPage(pageName, 'trackEndPage', arguments: arguments);
  }

  static void login() {
    nativeLogin();
  }

  static void logout({bool promptLoginStateInvalid = false, Map? args}) {
    nativeLogout(promptLoginStateInvalid: promptLoginStateInvalid, args: args);
  }

  static void putCommonLineJson(String json) {
    putNativeCommonLineJson(json);
  }

  static Future<String> getCommonLineJson() {
    return getNativeCommonLineJson();
  }

  static Future<String?> getCid() {
    return getNativeCid();
  }

  static Future<String> scan() async {
    return await Scan.openScanPage() ?? '';
  }

  static void sendBossPackaging(String json) {
    sendNativeBossPackaging(json);
  }

  static void speakText(String text, String businessCode) {
    speak(text, businessCode);
  }

//是否自营
  static Future<bool> isSelfDriver() {
    return isMyDriver();
  }

  static Future<String> getOrgList() {
    return getNativeOrgList();
  }

//backType: pop 1 present
  static void onBackPress({int backType = 0}) {
    if (Platform.isIOS) {
      iosBack(backType: backType);
    } else {
      SystemNavigator.pop();
    }
  }

  static void callPhone(String phoneNo) async {
    Uri uri = Uri.parse('tel:$phoneNo');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ToastUtils.openToast('您的设备不支持拨打电话');
    }
  }

  static void callPhoneChannel(String phoneNo) async {
    try {
      Map<String, dynamic> args = {};
      args["phoneNo"] = phoneNo;
      await COMMON_CHANNEL.invokeMethod("callPhone", args);
    } on PlatformException catch (_) {
      ToastUtils.openToast('您的设备不支持拨打电话');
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

  static getDeviceId() async {
    Map<dynamic, dynamic>? getDeviceInfo = await CommonChannel.COMMON_CHANNEL.invokeMethod('getDeviceInfo');
    String? deviceId = "";
    if (getDeviceInfo != null && getDeviceInfo.containsKey('deviceId')) {
      deviceId = getDeviceInfo['deviceId'];
    }
    return deviceId;
  }

  static afterSaleSuccess() async {
    bool afterSaleSuccess = await CommonChannel.COMMON_CHANNEL.invokeMethod('afterSaleSuccess');
    return afterSaleSuccess;
  }

  /// 获取 WGS84 坐标
  static Future<LocationInfoProxy> getLocationInfoWGS84({bool openDialog = true}) async {
    final result = await CommonChannel.COMMON_CHANNEL
        .invokeMethod('getLocationInfoWGS84', {"openDialog": openDialog});
    return LocationInfoProxy(result);
  }

  /// 获取 GCJ02 坐标
  static Future<LocationInfoProxy> getLocationInfoGCJ02({bool openDialog = true}) async {
    final result = await CommonChannel.COMMON_CHANNEL
        .invokeMethod('getLocationInfoGCJ02', {"openDialog": openDialog});
    return LocationInfoProxy(result);
  }

  /// 获取定位信息包含定位地址
  static Future<LocationInfoProxy> getLocationInfoWithAddress({bool openDialog = true}) async {
    final result = await CommonChannel.COMMON_CHANNEL
        .invokeMethod('getLocationInfoWithAddress', {"openDialog": openDialog});
    return LocationInfoProxy(result);
  }
}

/// 定位结果的代理类
class LocationInfoProxy {
  /// 结果 map
  Map<String, dynamic>? _resultMap;

  LocationInfoProxy(dynamic result) {
    if (result is! Map) {
      return;
    }

    _resultMap =  Map<String, dynamic>.from(result);
  }

  /// 获取定位结果
  /// 0: 失败
  /// 1: 成功
  int getCode() => _resultMap?['code'] ?? 0;

  /// 获取 lat
  double getLat() {
    final map = _resultMap;
    if (map == null) {
      return 0.0;
    }
    return map['lat']?.runtimeType == double ? map['lat'] : 0.0;
  }

  /// 获取 lng
  double getLng() {
    final map = _resultMap;
    if (map == null) {
      return 0.0;
    }
    return map['lng']?.runtimeType == double ? map['lng'] : 0.0;
  }

  /// 获取地址
  String getAddress() {
    final map = _resultMap;
    if (map == null) {
      return '';
    }
    return map['address'] ?? '';
  }

  /// 获取名称
  String getName() {
    final map = _resultMap;
    if (map == null) {
      return '';
    }
    return map['name'] ?? '';
  }

  /// 获取原始
  Map<String, dynamic> getSourceLocationInfo() {
    return _resultMap ?? {};
  }
}