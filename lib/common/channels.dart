///
/// Author: liyanjun43@jd.com
/// Date: 2021-02-02 17:24:22
/// FilePath: /mrd_flutter_framworks/lib/common/channels.dart
/// Description: 通信通道工具类，提供Flutter与原生平台的通信功能
///
part of '../mrd_flutter_framworks.dart';

/// 微信分享场景枚举
///
/// 定义微信分享的不同场景类型
enum WXScene {
  /// 聊天界面
  WXSceneSession, // 0

  /// 朋友圈
  WXSceneTimeline, // 1

  /// 收藏
  WXSceneFavorite, // 2

  /// 指定联系人
  WXSceneSpecifiedSession, // 3

  /// 状态
  WXSceneState, // 4
}

/// 微信小程序类型枚举
///
/// 定义微信小程序的不同版本类型
enum WXMiniProgramType {
  /// 正式版
  release, // 0

  /// 开发版
  test, // 1

  /// 体验版
  preview, //2
}

/// CommonChannel - 通信通道工具类
///
/// 提供Flutter与原生平台的通信功能，包括方法调用、事件监听等
/// 封装了常用的原生交互方法，如登录、分享、定位等
///
/// 核心功能:
/// - 初始化公共参数
/// - 原生方法调用
/// - 事件监听
/// - 页面路由
/// - 微信分享
/// - 定位服务
///
/// 使用场景:
/// - 获取用户信息
/// - 调用原生功能
/// - 监听原生事件
/// - 页面跳转
mixin CommonChannel {
  /// 方法通道
  ///
  /// 用于Flutter调用原生方法
  static const MethodChannel COMMON_CHANNEL = MethodChannel('mrd_flutter_framworks');

  /// 事件通道
  ///
  /// 用于原生向Flutter发送事件
  static const EventChannel COMMON_EVENT = EventChannel('plugins.flutter.io/mrd_flutter_framworks_event');

  /// 方法通道
  ///
  /// 司机登录插件通道
  static const MethodChannel INDIVIDUAL_DRIVER_LOGIN_CHANNEL = MethodChannel('individual_driver_login_plugin');

  /// 是否是京驿APP
  static bool isJyApp() {
    return appId == BaseConfigArgs.Driver_APP_ID;
  }

  /// 京东自营司机、三方司机、三方司机
  static int? driverType;

  /// 应用ID
  static int? appId;

  /// 用户PIN
  static String? pin;

  /// 真实PIN
  static String? truthPin;

  /// A2认证信息
  static String? a2;

  /// 账号信息
  static String? account;

  /// 开发模式类型
  static int? developModeType;

  /// 客户端版本
  static String? clientVersion;

  /// 客户端构建号
  static String? clientBuild;

  /// 文件路径
  static String? filesPath;

  /// 运营商代码
  static String? carrierCode;

  /// 运营商名称
  static String? carrierName;

  /// 账户名称
  static String? accountName;

  /// 个人信息
  static Map<dynamic, dynamic>? personinfo;

  /// 回归测试标志
  ///
  /// 0: 不是回归测试
  /// 1: 是回归测试
  static int returnTest = 0;

  /// 设备ID
  static String? deviceId;

  /// 编码后的PIN
  static String? encodePin;
  static String? lastName; // 姓氏
  static String? cacheVehicleNum; //缓存车牌

  /// 车队名称
  static String? carrierTeamName;

  /// 是否使用HttpDns
  static bool useHttpDns = false;

  /// 云端下发的HttpDns总开关
  static bool serverHttpDnsRootEnable = false;

  /// 本地存储的HttpDns总开关
  static bool localHttpDnsRootEnable = false;

  /// HttpDns解析出来的ip列表
  static List<String>? httpDnsIpList;

  /// 初始化公共参数
  ///
  /// 从原生平台获取并初始化各种公共参数，如用户信息、设备信息等
  /// 同时初始化日志系统
  static initCommonParams() async {
    bool isDev = false;
    try {
      platformCallBackSet();

      await getDriverType();
      pin = await getPin();
      a2 = await getA2();
      account = await getAccount();
      truthPin = pin;
      developModeType = await getDevelopModeType();
      returnTest = await getReturnTest();

      print("track initCommonParams ");
      PackageInfo pi = await PackageInfo.fromPlatform();
      // 优先使用 channel 传递过来的 version name 和 version code
      // 如果 Android 的话, 优先取 version code, 否则取 buildNumber
      // 其他的取 buildNumber
      if (Platform.isAndroid) {
        clientVersion = await getVersionName() ?? pi.version;
        final versionCode = await getVersionCode();
        clientBuild = versionCode == null ? pi.buildNumber : versionCode.toString();
      } else {
        clientVersion = pi.version;
        clientBuild = pi.buildNumber;
      }

      carrierCode = await getCarrierCode();
      carrierName = await getCarrierName();
      print("track initCommonParams $carrierCode,$carrierName");

      filesPath = await getFilesPath();
      accountName = await getAccountName();
      deviceId = await getDeviceId();
      encodePin = Uri.encodeFull(pin ?? '');
      lastName = await getLastName();
      carrierTeamName = await getCarrierTeamName();

      httpDnsIpList = await getIpListByHost(getHost());
      serverHttpDnsRootEnable = await getServerHttpDnsConfig('httpDnsRootEnable');
      localHttpDnsRootEnable = await getLocalHttpDnsConfig('httpDnsRootEnable');
      useHttpDns = serverHttpDnsRootEnable && localHttpDnsRootEnable;
      NetGlobalVariables.colorGateWayHeaders = await getColorGateWayHeader();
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
      final loginName = await getLoginName();
      final stringAppId = BaseConfigArgs.Driver_APP_ID;
      final keyPin = await getKeyPin();
      initWebView(keyPin, a2, loginName, clientVersion, stringAppId.toString());
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }


  /// 获取完整Host
  ///
  /// 根据当前环境类型返回对应的完整URL
  ///
  /// 返回值:
  /// - String 完整的Host
  static getHost() {
    switch (CommonChannel.developModeType) {
      case 0:
        return "test-proxy.jd.com";
      case 1:
        return "uat-proxy.jd.com";
      case 2:
      default:
        return "lop-proxy.jd.com";
    }
  }

  /// 获取司机类型
  static Future<int?> getDriverType() async {
    driverType = await getNativeDriverType();
    return driverType;
  }


  /// 获取webview 登录url
  static Future<String?> reqJumpToken(String url) async {
    return await reqNativeJumpToken(url);
  }


  /// 获取webview 人脸识别url
  static Future<String?> faceCheckByWebPage(String data) async {
    return await nativeFaceCheckByWebPage(data);
  }


  /// 更新司机类型
  static Future<bool> updateDriverType(int type) async {
    final dynamic result = await updateNativeDriverType(type);
    // 兼容 bool、int
    final isOk = result == true || result == 1;
    if (isOk) {
      driverType = type;
    }
    return isOk;
  }

  /// 打开flutter页面
  static void createPage(String name) async {
     createNativePage(name);
  }

  /// 关闭flutter页面
  static void destroyPage(String name) {
    destroyNativePage(name);
  }

  /// 获取缓存的任务操作车牌
  static Future<String?> getOperatorVehicleNumber() async {
    cacheVehicleNum = await getNativeOperatorVehicleNumber();
    return cacheVehicleNum;
  }

  /// 缓存任务操作车牌
  static Future<bool> cacheOperatorVehicleNumber(String vehicleNum) async {
    final dynamic result = await cacheNativeOperatorVehicleNumber(vehicleNum);
    // 兼容 bool、int
    final isOk = result == true || result == 1;
    if (isOk) {
      cacheVehicleNum = vehicleNum;
    }
    return isOk;
  }

  //选视频，type:0相册 1 拍摄
  // 录制时长：minSecond - maxSecond（3s-10分钟）
  //maxSize : 500M
  static Future<String?> openMedia({
    int type = 1,
    int? minSecond,
    int? maxSecond,
    int? maxSize,
  }) async {
    {
      try {
        return COMMON_CHANNEL.invokeMethod<String>(
            'openMedia', <String, dynamic>{'type': type, 'minSecond': minSecond ?? 3, 'maxSecond': maxSecond ?? 600, 'maxSize': maxSize ?? 500});
      } on PlatformException {
        return '';
      }
    }
  }

  /// 初始化个人信息
  ///
  /// 从原生平台获取并初始化个人信息
  /// 需要在Flutter工程初始化后手动调用
  static initPersonInfo() async {
    personinfo = await getPersonInfo();

    if (carrierCode == null || carrierCode!.isEmpty) {
      carrierCode = personinfo?['carrierCode'];
    }

    if (carrierName == null || carrierName!.isEmpty) {
      carrierName = personinfo?['carrierName'];
    }

    if (accountName == null || accountName!.isEmpty) {
      accountName = personinfo?['personalRealName'];
    }
  }

  /// 获取司机个人信息
  ///
  /// 从原生平台获取司机个人信息
  ///
  /// 返回值:
  /// - Future<Map<dynamic, dynamic>?> 司机个人信息
  static Future<Map<dynamic, dynamic>?> getPersonInfo() {
    return getNativePersonInfo();
  }

  /// 请求定位信息
  ///
  /// 从原生平台获取当前定位信息
  ///
  /// 返回值:
  /// - Future<Map<dynamic, dynamic>?> 定位信息
  static Future<Map<dynamic, dynamic>?> requestLocation() {
    return requestNativeLocation();
  }

  /// 点击埋点
  ///
  /// 记录用户点击事件
  ///
  /// 参数:
  /// - trackEventKey: String 埋点事件键
  /// - pageName: String 页面名称
  /// - args: Map<String, dynamic>? 附加参数
  static void clickTrack(String trackEventKey, String pageName, {Map<String, dynamic>? args}) {
    return nativeTrack(trackEventKey, pageName, arguments: args);
  }

  /// 打开WebView页面
  ///
  /// 调用原生WebView打开指定URL
  ///
  /// 参数:
  /// - url: String 要打开的URL
  /// - title: String 页面标题，默认为空
  /// - needNav: bool 是否需要导航栏，默认为true
  /// - isNeedLogin: bool 是否需要登录，默认为false
  /// - needUpdateUA: bool 是否需要更新UA，默认为false
  /// - isShowDisclaimer: bool 是否显示免责声明，默认为false
  /// - pageId: String 页面ID，默认为空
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

  /// 请求权限（无解释）
  ///
  /// 请求应用所需权限，不显示解释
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

  /// 请求权限
  ///
  /// 请求应用所需权限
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

  /// 请求定位权限
  ///
  /// [hasTimesLimit] 是否有限制次数
  static requestLocationPermission({bool hasTimesLimit = false}) async {
    try {
      var args = {"hasTimesLimit": hasTimesLimit == true ? "1" : "0"};
      logI('requestLocationPermission 获取权限请求', isCallSuper: true);
      if (Platform.isAndroid) {
        await COMMON_CHANNEL.invokeMethod("requestLocationPermission", args);
      }
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 请求电话状态权限
  ///
  /// 请求应用电话状态权限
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

  /// 路由跳转
  ///
  /// 跳转到原生页面
  ///
  /// 参数:
  /// - action: String 路由动作
  /// - args: Map<String, dynamic>? 附加参数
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

  /// 自定义埋点
  ///
  /// 记录自定义埋点事件
  ///
  /// 参数:
  /// - trackEventKey: String 埋点事件键
  /// - pageName: String? 页面名称
  /// - args: Map<String, String>? 附加参数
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

  /// 微信分享网页
  ///
  /// 调用微信SDK分享网页
  ///
  /// 参数:
  /// - webpageUrl: String 要分享的网页URL
  /// - title: String 分享标题，默认为空
  /// - description: String 分享描述，默认为空
  /// - mediaTagName: String 媒体标签名，默认为空
  /// - scene: WXScene 分享场景，默认为聊天界面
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

  /// 语音播报
  ///
  /// 调用语音合成播报文本
  ///
  /// 参数:
  /// - text: String 要播报的文本
  /// - businessCode: String 业务代码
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

  /// 停止语音播报
  ///
  /// 停止当前正在播放的语音
  static speakStop() async {
    try {
      logI('speakStop 播放语音停止', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("speakStop", {});
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 监听事件
  ///
  /// 监听原生平台发送的事件
  ///
  /// 参数:
  /// - onData: void Function(EventSinkBean event) 数据回调
  /// - onError: Function? 错误回调
  /// - onDone: void Function()? 完成回调
  /// - cancelOnError: bool? 是否在错误时取消
  ///
  /// 返回值:
  /// - StreamSubscription 事件订阅对象
  static StreamSubscription listenEvent(void Function(EventSinkBean event) onData,
      {Function? onError, void Function()? onDone, bool? cancelOnError}) {
    return COMMON_EVENT.receiveBroadcastStream().listen((dynamic data) {
      String origin = data as String;
      Map<String, dynamic> map = json.decode(origin);
      onData(EventSinkBean.fromJson(map));
    }, onError: onError);
  }

  /// 埋点
  ///
  /// 记录用户行为埋点
  ///
  /// 参数:
  /// - trackEventKey: String 埋点事件键
  /// - args: Map<String, dynamic>? 附加参数
  /// - pageName: String? 页面名称
  static void track(String trackEventKey, {Map<String, dynamic>? args, String? pageName}) {
    return nativeTrack(trackEventKey, pageName ?? 'click_page', arguments: args);
  }

  /// 页面开始埋点
  ///
  /// 记录页面开始访问埋点
  ///
  /// 参数:
  /// - pageName: String 页面名称
  /// - arguments: Map<String, dynamic>? 附加参数
  static trackBeginPage(String pageName, {Map<String, dynamic>? arguments}) async {
    trackPage(pageName, 'trackBeginPage', arguments: arguments);
    // 页面记录
    FlutterRouteRecorderEngine.instance.recordRouteEnter(pageName, parameters: arguments);
  }

  /// 页面结束埋点
  ///
  /// 记录页面结束访问埋点
  ///
  /// 参数:
  /// - pageName: String 页面名称
  /// - arguments: Map<String, dynamic>? 附加参数
  static trackEndPage(String pageName, {Map<String, dynamic>? arguments}) async {
    trackPage(pageName, 'trackEndPage', arguments: arguments);
    // 页面记录
    FlutterRouteRecorderEngine.instance.recordRouteExit(pageName, parameters: arguments);
  }

  /// 登录
  ///
  /// 调用原生登录功能
  static void login() {
    nativeLogin();
  }

  /// 登出
  ///
  /// 调用原生登出功能
  ///
  /// 参数:
  /// - promptLoginStateInvalid: bool 是否提示登录状态无效，默认为false
  /// - args: Map? 附加参数
  static void logout({bool promptLoginStateInvalid = false, Map? args}) {
    nativeLogout(promptLoginStateInvalid: promptLoginStateInvalid, args: args);
  }

  /// 存储通用线路JSON
  ///
  /// 将通用线路JSON存储到原生平台
  ///
  /// 参数:
  /// - json: String JSON字符串
  static void putCommonLineJson(String json) {
    putNativeCommonLineJson(json);
  }

  /// 获取通用线路JSON
  ///
  /// 从原生平台获取通用线路JSON
  ///
  /// 返回值:
  /// - Future<String> 通用线路JSON字符串
  static Future<String> getCommonLineJson() {
    return getNativeCommonLineJson();
  }

  /// 获取CID
  ///
  /// 从原生平台获取CID
  ///
  /// 返回值:
  /// - Future<String?> CID
  static Future<String?> getCid() {
    return getNativeCid();
  }

  /// 图片压缩
  ///
  /// 图片压缩调用原生能力
  ///
  /// 参数:
  /// - path: 文件路径
  static Future<String?> compressPhoto(String path) async{
    return await compressPhotoNative(path);
  }


  /// 扫描
  ///
  /// 调用扫描功能
  ///
  /// 返回值:
  /// - Future<String> 扫描结果
  static Future<String> scan() async {
    return await Scan.openScanPage() ?? '';
  }

  /// 发送BOSS包装
  ///
  /// 将BOSS包装数据发送到原生平台
  ///
  /// 参数:
  /// - json: String JSON字符串
  static void sendBossPackaging(String json) {
    sendNativeBossPackaging(json);
  }

  /// 语音播报文本（别名方法）
  ///
  /// 调用语音合成播报文本，功能与speak相同
  ///
  /// 参数:
  /// - text: String 要播报的文本
  /// - businessCode: String 业务代码
  static void speakText(String text, String businessCode) {
    speak(text, businessCode);
  }

  /// 是否自营司机
  ///
  /// 检查当前司机是否为自营司机
  ///
  /// 返回值:
  /// - Future<bool> 是否为自营司机
  static Future<bool> isSelfDriver() {
    return isMyDriver();
  }

  /// 获取组织列表
  ///
  /// 从原生平台获取组织列表
  ///
  /// 返回值:
  /// - Future<String> 组织列表JSON字符串
  static Future<String> getOrgList() {
    return getNativeOrgList();
  }

  /// 返回上一页
  ///
  /// 调用系统返回功能
  ///
  /// 参数:
  /// - backType: int 返回类型，0表示pop，1表示present，默认为0
  static void onBackPress({int backType = 0}) {
    if (Platform.isIOS) {
      iosBack(backType: backType);
    } else {
      SystemNavigator.pop();
    }
  }

  /// 拨打电话
  ///
  /// 调用系统拨号功能
  ///
  /// 参数:
  /// - phoneNo: String 电话号码
  static void callPhone(String phoneNo) async {
    Uri uri = Uri.parse('tel:$phoneNo');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      JDLToast.showText('您的设备不支持拨打电话');
    }
  }

  /// 通过通道拨打电话
  ///
  /// 通过原生通道调用拨号功能
  ///
  /// 参数:
  /// - phoneNo: String 电话号码
  static void callPhoneChannel(String phoneNo) async {
    try {
      Map<String, dynamic> args = {};
      args["phoneNo"] = phoneNo;
      await COMMON_CHANNEL.invokeMethod("callPhone", args);
    } on PlatformException catch (_) {
      JDLToast.showText('您的设备不支持拨打电话');
    }
  }

  /// 平台回调初始化标志
  static bool _platformCallbackInited = false;

  /// 设置平台回调
  ///
  /// 设置原生平台调用Flutter的回调处理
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

  /// 打开微信小程序
  ///
  /// 调用微信SDK打开小程序
  ///
  /// 参数:
  /// - userName: String 小程序原始ID
  /// - path: String 小程序页面路径
  /// - type: WXMiniProgramType 小程序类型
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

  /// 重启Flutter页面
  static restartFlutterPage() {
    try {
      print('flutter framworks restartFlutterPage channel');
      INDIVIDUAL_DRIVER_LOGIN_CHANNEL.invokeMethod("restartFlutterPage");
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 获取设备ID
  ///
  /// 从原生平台获取设备ID
  ///
  /// 返回值:
  /// - Future<String?> 设备ID
  static getDeviceId() async {
    Map<dynamic, dynamic>? getDeviceInfo = await CommonChannel.COMMON_CHANNEL.invokeMethod('getDeviceInfo');
    String? deviceId = "";
    if (getDeviceInfo != null && getDeviceInfo.containsKey('deviceId')) {
      deviceId = getDeviceInfo['deviceId'];
    }
    return deviceId;
  }

  /// 售后成功
  ///
  /// 通知原生平台售后成功
  ///
  /// 返回值:
  /// - Future<bool> 是否成功
  static afterSaleSuccess() async {
    bool afterSaleSuccess = await CommonChannel.COMMON_CHANNEL.invokeMethod('afterSaleSuccess');
    return afterSaleSuccess;
  }

  /// 获取WGS84坐标系的定位信息
  ///
  /// 从原生平台获取WGS84坐标系的定位信息
  ///
  /// 参数:
  /// - openDialog: bool 是否打开对话框，默认为true
  ///
  /// 返回值:
  /// - Future<LocationInfoProxy> 定位信息代理对象
  static Future<LocationInfoProxy> getLocationInfoWGS84(
      {bool openDialog = true, Map<String, dynamic>? customParams, Map<String, dynamic>? locationExtra}) async {
    final params = {};
    params["openDialog"] = openDialog;
    if (customParams != null) {
      params.addAll(customParams);
    }
    params["locationExtra"] = locationExtra;
    final result = await CommonChannel.COMMON_CHANNEL.invokeMethod('getLocationInfoWGS84', params);
    return LocationInfoProxy(result);
  }

  /// 获取GCJ02坐标系的定位信息
  ///
  /// 从原生平台获取GCJ02坐标系的定位信息
  ///
  /// 参数:
  /// - openDialog: bool 是否打开对话框，默认为true
  ///
  /// 返回值:
  /// - Future<LocationInfoProxy> 定位信息代理对象
  static Future<LocationInfoProxy> getLocationInfoGCJ02(
      {bool openDialog = true, Map<String, dynamic>? customParams, Map<String, dynamic>? locationExtra}) async {
    final params = {};
    params["openDialog"] = openDialog;
    if (customParams != null) {
      params.addAll(customParams);
    }
    params["locationExtra"] = locationExtra;
    final result = await CommonChannel.COMMON_CHANNEL.invokeMethod('getLocationInfoGCJ02', params);
    return LocationInfoProxy(result);
  }

  /// 缓存城配的任务车牌
  static void cacheTrainVehicleNumber(String vehicleNumber) async {
    try {
      final params = {};
      params["vehicleNumber"] = vehicleNumber;
      logI('cacheTrainVehicleNumber 缓存城配车牌', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("cacheTrainVehicleNumber", params);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 获取包含地址的定位信息
  ///
  /// 从原生平台获取包含地址的定位信息
  ///
  /// 参数:
  /// - openDialog: bool 是否打开对话框，默认为true
  ///
  /// 返回值:
  /// - Future<LocationInfoProxy> 定位信息代理对象
  static Future<LocationInfoProxy> getLocationInfoWithAddress(
      {bool openDialog = true, Map<String, dynamic>? customParams, Map<String, dynamic>? locationExtra}) async {
    final params = {};
    params["openDialog"] = openDialog;
    if (customParams != null) {
      params.addAll(customParams);
    }
    params["locationExtra"] = locationExtra;
    final result = await CommonChannel.COMMON_CHANNEL.invokeMethod('getLocationInfoWithAddress', params);
    return LocationInfoProxy(result);
  }

  /// 获取版本名称
  /// 当前只支持 Android
  /// 为了防止有老版本问题, 这里对基础写死的版本判断, 如果是默认的就返回 null
  static Future<String?> getVersionName() async {
    final result = await CommonChannel.COMMON_CHANNEL.invokeMethod('getVersionName');
    if (result is String) {
      return result == '3.9.0.0' ? null : result;
    }
    return null;
  }

  /// 获取版本 code
  static Future<int?> getVersionCode() async {
    if (!Platform.isAndroid) {
      return null;
    }
    final result = await CommonChannel.COMMON_CHANNEL.invokeMethod('getVersionCode');
    if (result is int) {
      return result == 39000 ? null : result;
    }
    return null;
  }

  /// 更新通用配置
  static updateCommonFunctionConfig(Map<String, dynamic>? configMap) {
    try {
      COMMON_CHANNEL.invokeMethod("updateCommonFunctionConfig", configMap);
    } on PlatformException catch (e) {
      logE(e.message);
    }
  }

  /// 获取HttpDns解析出来的ip结果
  static Future<List<String>?> getIpListByHost(String host) async {
    List<String>? ipList = await getNativeIpListByHost(host);
    return ipList ?? [];
  }

  /// 获取云端的HttpDns配置
  static Future<bool> getServerHttpDnsConfig(String key, {bool defValue = false}) async {
    Map<dynamic, dynamic>? map = await getNativeServerHttpDnsConfig();
    return map?[key] ?? defValue;
  }

  /// 获取本地持久化存储的HttpDns配置
  static Future<bool> getLocalHttpDnsConfig(String key, {bool defValue = false}) async {
    bool? value = await getNativeLocalHttpDnsConfig(key);
    return value ?? defValue;
  }

  /// 获取染色环境headers
  ///
  /// 从原生平台获取染色环境headers
  ///
  /// 返回值:map：<k:v>
  static Future<Map?> getColorGateWayHeader() async {
    try {
      return nativeGetColorGateWayHeader();
    } on PlatformException {
      return null;
    }
  }

  /// 更新本地HttpDns配置
  static void updateLocalHttpDnsConfig(String key, bool value) {
    updateNativeLocalHttpDnsConfig(key, value);
  }

  /// 更新远端HttpDns配置
  static void updateServerHttpDnsConfig(String key, bool value) {
    updateNativeServerHttpDnsConfig(key, value);
  }

  /// 更新APP版本
  static void checkAppVersions() {
    try {
      COMMON_CHANNEL.invokeMethod("checkAppVersions");
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  /// 更新APP版本
  static void upgradeAppVersion(int? appId) {
    try {
      Map<String, dynamic> args = {};
      args["appId"] = appId;
      COMMON_CHANNEL.invokeMethod("upgradeAppVersion", args);
    } on PlatformException catch (e) {
      print(e.message);
    }
  }

  /// 发送扫描结果到原生平台
  ///
  /// 将扫描到的码值通过Channel传递给原生代码处理
  ///
  /// 参数:
  /// - code: String 扫描到的码值
  ///
  /// 返回值:
  /// - Future<bool> 是否发送成功
  static Future<bool> sendScanResult(String code) async {
    try {
      Map<String, dynamic> args = {};
      args["code"] = code;
      logI('sendScanResult 发送扫描结果: $args', isCallSuper: true);
      await COMMON_CHANNEL.invokeMethod("sendScanResult", args);
      // 兼容 bool、int
      logI('sendScanResult 发送结果成功');
      return true;
    } on PlatformException catch (e) {
      logE('sendScanResult 发送失败: ${e.message}');
      return false;
    }
  }

}

/// LocationInfoProxy - 定位信息代理类
///
/// 封装定位结果信息，提供便捷的访问方法
///
/// 核心功能:
/// - 解析定位结果
/// - 提供经纬度、地址等信息的访问方法
///
/// 使用场景:
/// - 获取当前位置信息
/// - 地图定位
/// - 位置相关功能
class LocationInfoProxy {
  /// 结果映射
  ///
  /// 存储定位结果的原始数据
  Map<String, dynamic>? _resultMap;

  /// 构造函数
  ///
  /// 解析原始定位结果
  ///
  /// 参数:
  /// - result: dynamic 原始定位结果
  LocationInfoProxy(dynamic result) {
    if (result is! Map) {
      return;
    }

    _resultMap = Map<String, dynamic>.from(result);
  }

  /// 获取定位结果代码
  ///
  /// 0: 失败
  /// 1: 成功
  ///
  /// 返回值:
  /// - int 结果代码
  int getCode() => _resultMap?['code'] ?? 0;

  /// 获取纬度
  ///
  /// 返回值:
  /// - double 纬度值，失败时返回0.0
  double getLat() {
    final map = _resultMap;
    if (map == null) {
      return 0.0;
    }
    return map['lat']?.runtimeType == double ? map['lat'] : 0.0;
  }

  /// 获取经度
  ///
  /// 返回值:
  /// - double 经度值，失败时返回0.0
  double getLng() {
    final map = _resultMap;
    if (map == null) {
      return 0.0;
    }
    return map['lng']?.runtimeType == double ? map['lng'] : 0.0;
  }

  /// 获取地址
  ///
  /// 返回值:
  /// - String 地址字符串，失败时返回空字符串
  String getAddress() {
    final map = _resultMap;
    if (map == null) {
      return '';
    }
    return map['address'] ?? '';
  }

  /// 获取名称
  ///
  /// 返回值:
  /// - String 位置名称，失败时返回空字符串
  String getName() {
    final map = _resultMap;
    if (map == null) {
      return '';
    }
    return map['name'] ?? '';
  }

  /// 获取原始定位信息
  ///
  /// 返回值:
  /// - Map<String, dynamic> 原始定位信息映射，失败时返回空映射
  Map<String, dynamic> getSourceLocationInfo() {
    return _resultMap ?? {};
  }

  ///允许外部修改定位信息
  void modifyLocationInfo(Map<String, dynamic> locationInfo) {
    _resultMap = locationInfo;
  }

  /// 检查定位信息是否有效，并二次确认
  static Future<bool> checkLocationValid({
    double? lat = 0,
    double? lng = 0,
    bool? locFailRetryAlert = false,
    String? locFailRetryAlertTitle,
  }) async {
    try {
      bool res = true;
      //经纬度获取失败，且需要二次确认
      if (((lat ?? 0) == 0 || (lng ?? 0) == 0) && locFailRetryAlert == true) {
        res =  await showJDLAlert(title: '提示',
          content: locFailRetryAlertTitle ?? '经纬度获取失败，可能会被判定定位异常，是否继续',
          autoActionPop: false,
          actions: [
            JDLAlertAction(
              title: '重试',
              onPressed: () => gt.Get.back(result: false),
            ),
            JDLAlertAction(
              title: '继续',
              isPrimary: true,
              onPressed: () => gt.Get.back(result: true),
            ),
          ],) ?? true;
      }
      return res;
    } catch (e) {
      return true;
    }

  }
}
