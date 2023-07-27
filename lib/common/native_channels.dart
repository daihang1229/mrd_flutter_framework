import 'package:flutter/services.dart';

const MethodChannel _COMMON_CHANNEL = const MethodChannel('mrd_flutter_framworks');

Future<int?> getDevelopModeType() {
  return _COMMON_CHANNEL.invokeMethod("getDevelopModeType");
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

Future<String> getNativeOrgList() async {
  String barcode = "";
  try {
    barcode = await _COMMON_CHANNEL.invokeMethod("getOrgList");
  } on PlatformException {}
  return barcode;
}

void nativeTrack(String trackEventKey, {Map<String, dynamic>? args}) {
  try {
    if (args == null) {
      args = {};
    }
    args["track_event_key"] = trackEventKey;
    _COMMON_CHANNEL.invokeMethod("track", args);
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
Future<int> authorityCode() async {
  try {
    int result = await _COMMON_CHANNEL.invokeMethod("authorityCode");
    return result;
  } on PlatformException catch (e) {
    print(e.message);
    return -1;
  }
}

Future<String> getNativeCommonLineJson() async {
  try {
    String result = await _COMMON_CHANNEL.invokeMethod("getCommonLineJson");
    return result;
  } on PlatformException catch (e) {
    print(e.message);
    return '';
  }
}

void nativeLogout({bool promptLoginStateInvalid = false}) {
  try {
    _COMMON_CHANNEL.invokeMethod("logout", {"promptLoginStateInvalid": promptLoginStateInvalid});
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

void iosBack() {
  _COMMON_CHANNEL.invokeMethod("onBackPress");
}
