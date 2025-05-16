import 'package:flutter/services.dart';

const MethodChannel _COMMON_CHANNEL = MethodChannel('mrd_flutter_framworks');

Future<int?> getDevelopModeType() {
  return _COMMON_CHANNEL.invokeMethod("getDevelopModeType");
}

Future<int> getReturnTest() async {
  int? returnTest = 0;
  try {
    returnTest = await _COMMON_CHANNEL.invokeMethod("getReturnTest");
    returnTest = returnTest ?? 0;
  } on PlatformException {}
  return returnTest ?? 0;
}

Future<String?> getPin() {
  return _COMMON_CHANNEL.invokeMethod("getPin");
}

Future<String?> getA2() {
  return _COMMON_CHANNEL.invokeMethod("getA2");
}

Future<String?> getAccount() {
  return _COMMON_CHANNEL.invokeMethod("getAccount");
}

Future<String?> getCarrierCode() {
  return _COMMON_CHANNEL.invokeMethod("getCarrierCode");
}

Future<String?> getCarrierName() {
  return _COMMON_CHANNEL.invokeMethod("getCarrierName");
}

Future<String?> getFilesPath() {
  return _COMMON_CHANNEL.invokeMethod("getFilesPath");
}

Future<String?> getAccountName() {
  return _COMMON_CHANNEL.invokeMethod("getAccountName");
}

Future<Map<dynamic, dynamic>?> getNativePersonInfo() async {
  return await _COMMON_CHANNEL.invokeMethod("getpersoninfo");
}

Future<Map<dynamic, dynamic>?> requestNativeLocation() async {
  return await _COMMON_CHANNEL.invokeMethod("getLocationInfoWGS84");
}


Future<String> getNativeOrgList() async {
  String barcode = "";
  try {
    barcode = await _COMMON_CHANNEL.invokeMethod("getOrgList");
  } on PlatformException {}
  return barcode;
}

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

//角色
Future<bool> isMyDriver() async {
  try {
    bool result = await _COMMON_CHANNEL.invokeMethod("isMyDriver");
    return result;
  } on PlatformException catch (e) {
    print(e.message);
    return false;
  }
}

Future<String> getNativeCommonLineJson() async {
  try {
    String? result = await _COMMON_CHANNEL.invokeMethod("getCommonLineJson");
    return result ?? '';
  } on PlatformException catch (e) {
    print(e.message);
    return '';
  }
}

void nativeLogin() {
  try {
    _COMMON_CHANNEL.invokeMethod("login");
  } on PlatformException catch (e) {
    print(e.message);
  }
}

void nativeLogout({bool promptLoginStateInvalid = false, Map? args}) {
  try {
    _COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid, "args": args});
  } on PlatformException catch (e) {
    print(e.message);
  }
}

void putNativeCommonLineJson(String json) {
  try {
    _COMMON_CHANNEL.invokeMethod("putCommonLineJson", <String, String>{"json": json});
  } on PlatformException catch (e) {
    print(e.message);
  }
}

void sendNativeBossPackaging(String json) {
  try {
    _COMMON_CHANNEL.invokeMethod("sendBossPackaging", <String, String>{"result": json});
  } on PlatformException {}
}

Future<String?> getNativeCid() {
  return _COMMON_CHANNEL.invokeMethod("getCid");
}

void iosBack({int backType = 0}) {
  _COMMON_CHANNEL.invokeMethod("onBackPress", backType);
}
