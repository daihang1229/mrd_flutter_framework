///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/common/native_channels.dart
/// Description: 原生通道工具类，提供Flutter与原生平台的底层通信方法
///
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:jpat_webview_page/src/yl_webview/cookie/yl_cookie_helper.dart';

/// 公共方法通道
///
/// 用于Flutter调用原生方法的通道
const MethodChannel _COMMON_CHANNEL = MethodChannel('mrd_flutter_framworks');

///初始化weiview cookie公共参数
void initWebView(String? pin, String? a2, String? loginName, String? appVersion, String? appId,) {
  YLCookieHelper.initializeCookieParams(
      pin: pin ?? '', a2: a2 ?? '', loginName: loginName ?? '', appVersion: appVersion ?? '', passportAppid: appId ?? '');
}

/// 获取用户名称
///
/// 从原生平台获取用户的名称
///
/// 返回值:
/// - Future<String?> 用户登录名称
Future<String?> getLoginName() {
  return _COMMON_CHANNEL.invokeMethod("getLoginName");
}



/// 获取开发模式类型
///
/// 从原生平台获取当前应用的开发模式类型
///
/// 返回值:
/// - Future<int?> 开发模式类型
///   - 0: 开发环境
///   - 1: 测试环境
///   - 2: 生产环境
Future<int?> getDevelopModeType() {
  return _COMMON_CHANNEL.invokeMethod("getDevelopModeType");
}

/// 获取回归测试标志
///
/// 从原生平台获取是否处于回归测试模式
///
/// 返回值:
/// - Future<int> 回归测试标志
///   - 0: 不是回归测试
///   - 1: 是回归测试
Future<int> getReturnTest() async {
  int? returnTest = 0;
  try {
    returnTest = await _COMMON_CHANNEL.invokeMethod("getReturnTest");
    returnTest = returnTest ?? 0;
  } on PlatformException {}
  return returnTest ?? 0;
}

/// 获取用户PIN
///
/// 从原生平台获取用户的PIN标识
///
/// 返回值:
/// - Future<String?> 用户PIN
Future<String?> getPin() {
  return _COMMON_CHANNEL.invokeMethod("getPin");
}

Future<String?> getNativeOperatorVehicleNumber() {
  return _COMMON_CHANNEL.invokeMethod("getOperatorVehicleNumber");
}

Future<bool> cacheNativeOperatorVehicleNumber(String vehicleNum) async {
  try {
    Map<String, dynamic> args = {};
    args["vehicleNumber"] = vehicleNum;
    final result = await _COMMON_CHANNEL.invokeMethod("cacheOperatorVehicleNumber", args);
    return result == true || result == 1;
  } on PlatformException catch (e) {
    print(e.message);
    return false;
  }
}

Future<int?> getNativeDriverType() {
  return _COMMON_CHANNEL.invokeMethod("getDriverType");
}


///
///  同步h5登录状态，获取带token的url
/// 参数:
/// - url: h5 url
Future<String?> reqNativeJumpToken(String url) async {
  try {
    Map<String, dynamic> args = {};
    args["url"] = url;
    return _COMMON_CHANNEL.invokeMethod("reqJumpToken", args);
  } on PlatformException catch (e) {
    print(e.message);
    return null;
  }
}


///
///  同步h5登录状态，获取带token的url
/// 参数:
/// - url: h5 url
Future<String?> nativeFaceCheckByWebPage(String data) async {
  try {
    Map<String, dynamic> args = {};
    args["data"] = data;
    return _COMMON_CHANNEL.invokeMethod("faceCheckByWebPage", args);
  } on PlatformException catch (e) {
    print(e.message);
    return null;
  }
}

Future<bool> updateNativeDriverType(int driverType) async {
  final result = await _COMMON_CHANNEL.invokeMethod("updateDriverType", driverType);
  // 兼容 int 和 bool 的返回
  return result == true || result == 1;
}

/// 页面埋点
///
/// 调用原生平台的页面埋点功能记录页面访问
/// 参数:
/// - pageName: String 页面名称
void createNativePage(String pageName) async {
  if (!Platform.isAndroid) {
    return;
  }
  try {
    Map<String, dynamic> args = {};
    args["page_name"] = pageName;
    await _COMMON_CHANNEL.invokeMethod('Flutter_create', args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}


/// 页面埋点
///
/// 调用原生平台的页面埋点功能记录页面访问
///
/// 参数:
/// - pageName: String 页面名称
void destroyNativePage(String pageName) async {
  if (!Platform.isAndroid) {
    return;
  }
  try {
    Map<String, dynamic> args = {};
    args["page_name"] = pageName;
    await _COMMON_CHANNEL.invokeMethod('Flutter_destroy', args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 获取A2认证信息
///
/// 从原生平台获取A2认证信息
///
/// 返回值:
/// - Future<String?> A2认证信息
Future<String?> getA2() {
  return _COMMON_CHANNEL.invokeMethod("getA2");
}

/// 获取keypin
///
/// 从原生平台获取获取keypin
///
/// 返回值:
/// - Future<String?> 获取keypin
Future<String?> getKeyPin() {
  return _COMMON_CHANNEL.invokeMethod("getKeyPin");
}

/// 获取账号信息
///
/// 从原生平台获取账号信息
///
/// 返回值:
/// - Future<String?> 账号信息
Future<String?> getAccount() {
  return _COMMON_CHANNEL.invokeMethod("getAccount");
}

/// 获取运营商代码
///
/// 从原生平台获取运营商代码
///
/// 返回值:
/// - Future<String?> 运营商代码
Future<String?> getCarrierCode() {
  return _COMMON_CHANNEL.invokeMethod("getCarrierCode");
}

/// 获取运营商名称
///
/// 从原生平台获取运营商名称
///
/// 返回值:
/// - Future<String?> 运营商名称
Future<String?> getCarrierName() {
  return _COMMON_CHANNEL.invokeMethod("getCarrierName");
}

/// 获取文件路径
///
/// 从原生平台获取应用文件存储路径
///
/// 返回值:
/// - Future<String?> 文件路径
Future<String?> getFilesPath() {
  return _COMMON_CHANNEL.invokeMethod("getFilesPath");
}

/// 获取账户名称
///
/// 从原生平台获取账户名称
///
/// 返回值:
/// - Future<String?> 账户名称
Future<String?> getAccountName() {
  return _COMMON_CHANNEL.invokeMethod("getAccountName");
}

/// 获取姓氏
Future<String?> getLastName() {
  return _COMMON_CHANNEL.invokeMethod("getLastName");
}

/// 获取车队名称
Future<String?> getCarrierTeamName() {
  return _COMMON_CHANNEL.invokeMethod("getCarrierTeamName");
}

Future<Map<dynamic, dynamic>?> getNativePersonInfo() async {
  return await _COMMON_CHANNEL.invokeMethod("getpersoninfo");
}

/// 请求定位信息
///
/// 从原生平台获取WGS84坐标系的定位信息
///
/// 返回值:
/// - Future<Map<dynamic, dynamic>?> 定位信息映射
Future<Map<dynamic, dynamic>?> requestNativeLocation() async {
  return await _COMMON_CHANNEL.invokeMethod("getLocationInfoWGS84");
}

/// 获取组织列表
///
/// 从原生平台获取组织列表信息
///
/// 返回值:
/// - Future<String> 组织列表JSON字符串
Future<String> getNativeOrgList() async {
  String barcode = "";
  try {
    barcode = await _COMMON_CHANNEL.invokeMethod("getOrgList");
  } on PlatformException {}
  return barcode;
}

/// 原生埋点
///
/// 调用原生平台的埋点功能记录用户行为
///
/// 参数:
/// - trackEventKey: String 埋点事件键
/// - pageName: String 页面名称
/// - arguments: Map<String, dynamic>? 附加参数
void nativeTrack(String trackEventKey, String pageName, {Map<String, dynamic>? arguments}) {
  try {
    Map<String, dynamic> args = {};
    args["track_event_key"] = trackEventKey;
    args["page_name"] = pageName;
    args["page_args"] = arguments ?? {};
    _COMMON_CHANNEL.invokeMethod("track", args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 页面埋点
///
/// 调用原生平台的页面埋点功能记录页面访问
///
/// 参数:
/// - pageName: String 页面名称
/// - actionName: String 动作名称，如'trackBeginPage'或'trackEndPage'
/// - arguments: Map<String, dynamic>? 附加参数
void trackPage(String pageName, String actionName, {Map<String, dynamic>? arguments}) async {
  try {
    Map<String, dynamic> args = {};
    args["page_name"] = pageName;
    args["page_args"] = arguments ?? {};
    await _COMMON_CHANNEL.invokeMethod(actionName, args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 曝光埋点
///
/// 调用原生平台的页面埋点功能记录页面访问
///
/// 参数:
/// - actionName: String 动作名称，如'trackBeginPage'或'trackEndPage'
/// - arguments: Map<String, dynamic>? 附加参数
// void trackExposureEvent(String exposureEvent,
//     {Map<String, dynamic>? arguments}) async {
//   try {
//     Map<String, dynamic> args = {};
//     args["track_event_key"] = exposureEvent;
//     args["page_args"] = arguments ?? {};
//     await _COMMON_CHANNEL.invokeMethod("trackExposureEvent", args);
//   } on PlatformException catch (e) {
//     print(e.message);
//   }
// }

/// 语音播报
///
/// 调用原生平台的语音合成功能播报文本
///
/// 参数:
/// - text: String 要播报的文本
/// - businessCode: String 业务代码
void speak(String text, String businessCode) async {
  try {
    Map<String, dynamic> args = {};
    args["text"] = text;
    args["businessCode"] = businessCode;
    await _COMMON_CHANNEL.invokeMethod("speak", args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 检查是否为自营司机
///
/// 从原生平台获取当前司机是否为自营司机
///
/// 返回值:
/// - Future<bool> 是否为自营司机
Future<bool> isMyDriver() async {
  try {
    bool result = await _COMMON_CHANNEL.invokeMethod("isMyDriver");
    return result;
  } on PlatformException catch (e) {
    print(e.message);
    return false;
  }
}

/// 获取通用线路JSON
///
/// 从原生平台获取通用线路JSON数据
///
/// 返回值:
/// - Future<String> 通用线路JSON字符串
Future<String> getNativeCommonLineJson() async {
  try {
    String? result = await _COMMON_CHANNEL.invokeMethod("getCommonLineJson");
    return result ?? '';
  } on PlatformException catch (e) {
    print(e.message);
    return '';
  }
}

/// 原生登录
///
/// 调用原生平台的登录功能
void nativeLogin() {
  try {
    _COMMON_CHANNEL.invokeMethod("login");
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 原生登出
///
/// 调用原生平台的登出功能
///
/// 参数:
/// - promptLoginStateInvalid: bool 是否提示登录状态无效，默认为false
/// - args: Map? 附加参数
void nativeLogout({bool promptLoginStateInvalid = false, Map? args}) {
  try {
    _COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid, "args": args});
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 存储通用线路JSON
///
/// 将通用线路JSON数据存储到原生平台
///
/// 参数:
/// - json: String JSON字符串
void putNativeCommonLineJson(String json) {
  try {
    _COMMON_CHANNEL.invokeMethod("putCommonLineJson", <String, String>{"json": json});
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 发送BOSS包装
///
/// 将BOSS包装数据发送到原生平台
///
/// 参数:
/// - json: String JSON字符串
void sendNativeBossPackaging(String json) {
  try {
    _COMMON_CHANNEL.invokeMethod("sendBossPackaging", <String, String>{"result": json});
  } on PlatformException {}
}

/// 获取CID
///
/// 从原生平台获取CID
///
/// 返回值:
/// - Future<String?> CID
Future<String?> getNativeCid() {
  return _COMMON_CHANNEL.invokeMethod("getCid");
}

/// iOS返回
///
/// 调用iOS平台的返回功能
///
/// 参数:
/// - backType: int 返回类型，0表示pop，1表示present，默认为0
void iosBack({int backType = 0}) {
  _COMMON_CHANNEL.invokeMethod("onBackPress", backType);
}

/// 获取HttpDns解析出来的ip结果
Future<List<String>?> getNativeIpListByHost(String host) async {
  try {
    List? result = await _COMMON_CHANNEL.invokeMethod("getIpListByHost", <String, String>{"host": host});
    List<String>? ipList = result?.map((e) => e as String).toList();
    return ipList;
  } on PlatformException {
    return null;
  }
}


/// 图片压缩
///
/// 图片压缩调用原生能力
///
/// 参数:
/// - path: 文件路径
Future<String?> compressPhotoNative(String path) async{
  try {
    String? result = await _COMMON_CHANNEL.invokeMethod("compressPhoto", <String, String>{"path": path});
    return result;
  } on PlatformException {
    return null;
  }
}

/// 获取云端HttpDns配置
Future<Map?>? getNativeServerHttpDnsConfig() async {
  try {
    Map? result = await _COMMON_CHANNEL.invokeMethod("getServerHttpDnsConfig");
    return result;
  } on PlatformException {
    return null;
  }
}

/// 获取本地HttpDns配置
Future<bool?> getNativeLocalHttpDnsConfig(String key) async {
  try {
    bool? result = await _COMMON_CHANNEL.invokeMethod("getLocalHttpDnsConfig", <String, String>{"key": key});
    return result;
  } on PlatformException {
    return null;
  }
}

/// 获取染色环境headers
///
/// 从原生平台获取染色环境headers
///
/// 返回值:map：<k:v>
Future<Map?> nativeGetColorGateWayHeader() async {
  Map? colorGateWayHeader = {};
  try {
    colorGateWayHeader =
        await _COMMON_CHANNEL.invokeMethod("getColorGateWayHeader") ?? {};
  } on PlatformException {}
  return colorGateWayHeader;
}

/// 更新本地HttpDns配置
void updateNativeLocalHttpDnsConfig(String key, dynamic value) {
  try {
    Map<String, dynamic> args = {};
    args["key"] = key;
    args["value"] = value;
    _COMMON_CHANNEL.invokeMethod("updateLocalHttpDnsConfig", args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}

/// 更新远端HttpDns配置给原生
void updateNativeServerHttpDnsConfig(String key, dynamic value) {
  try {
    Map<String, dynamic> args = {};
    args["key"] = key;
    args["value"] = value;
    _COMMON_CHANNEL.invokeMethod("updateServerHttpDnsConfig", args);
  } on PlatformException catch (e) {
    print(e.message);
  }
}
