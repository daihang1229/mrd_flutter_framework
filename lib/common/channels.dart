part of jd.mrd_flutter_frameworks;

enum iOSBackType {
  dismiss,
  pop,
}

mixin CommonChannel {
  static String? pin;
  static String? truthPin;
  static String? a2;
  static String? account;
  static int? developModeType;
  static String? clientVersion;
  static String? carrierCode;
  static String? carrierName;
  static String? filesPath;
  static String? accountName;
  static int returnTest = 0;//0 不是回归 1 是回归测试


  static initCommonParams() async {
    bool isDev = false;
    try {
      if (isDev) {
        pin = 'jingguanjia';
        truthPin = 'jingguanjia';
        account = 'jingguanjia';
        a2 = 'AAJi_gdfAEAnhsk8kRt3lgj71gMHYAnhVko3H8nxcxJNVQRuMFvwSw9aIh6efBzY8V7Gt0Z99-CwReknBrKuMoYZ-M5oqrFU';
        developModeType = 0;
      } else {
        pin = await getPin();
        a2 = await getA2();
        account = await getAccount();
        truthPin = pin;
        developModeType = await getDevelopModeType();
        returnTest = await getReturnTest();
      }

      PackageInfo pi = await PackageInfo.fromPlatform();
      clientVersion = pi.version;

      carrierCode = await getCarrierCode();
      carrierName = await getCarrierName();

      filesPath = await getFilesPath();
      accountName = await getAccountName();

      JpatLogger.initialize(
        //app名称
        '京管家',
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
      print(e.message);
    }
  }

  static void clickTrack(String trackEventKey, String pageName, {Map<String, dynamic>? args}) {
    return nativeTrack(trackEventKey, pageName, arguments: args);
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

  static void logout({bool promptLoginStateInvalid = false}) {
    nativeLogout(promptLoginStateInvalid: promptLoginStateInvalid);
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

  static void onBackPress({iOSBackType backType = iOSBackType.pop}) {
    if (Platform.isIOS) {
      iosBack(backType: backType);
    } else {
      SystemNavigator.pop();
    }
  }

  static void callPhone(String phoneNo) async {
    Uri uri = Uri.parse('tel:$phoneNo');
    if (await canLaunchUrl(uri)) {
      launchUrl(uri);
    } else {
      ToastUtils.openToast('您的设备不支持拨打电话');
    }
  }
}
