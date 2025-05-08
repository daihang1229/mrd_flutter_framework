///
/// Author: liyanjun43@jd.com
/// Date: 2021-04-21 14:39:44
/// FilePath: /individual_driver/lib/utils/permission_utils.dart
/// Description:
///
import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:permission_handler/permission_handler.dart';

import '../base/config.dart';
import '../mrd_flutter_framworks.dart';

class PermissionUtils {
  /// 弹出跳转设置的提示框
  static void showPermissionDetailDialog(BuildContext context, String content, Function btn2Event,
      {bool btn2EventFunctionWithContext = false}) {
    JDDialogCommonUtils.showCommontDialog(context, content,
        btn2String: '我知道了',
        showLeftBtn: false,
        btn2Event: btn2Event,
        btn2EventFunctionWithContext: btn2EventFunctionWithContext);
  }

  ///检查task定位权限
  static Future<bool> checkTaskLocationStatus({String tip = '请您开启定位服务，以便获取您的轨迹定位'}) async {
    Completer<bool> completer = Completer<bool>();
    Future<bool> future = completer.future;
    BuildContext context = comNavigatorKey.currentContext!;
    if (await PermissionUtils.checkPermissionGPS() == false) {
      JDDialogCommonUtils.showCommontDialog(context, tip,
          title: '系统定位服务已关闭',
          btn1String: "取消",
          btn1Event: () {
            NavigatorUtil.pop(context);
            completer.complete(false);
          },
          btn2String: "确定",
          btn2Event: () {
            CommonChannel.COMMON_CHANNEL.invokeMethod('jumpGPSSetting');
            NavigatorUtil.pop(context);
            completer.complete(false);
          });
    } else if (await PermissionUtils.checkPermissionLocation() == false) {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.locationWhenInUse,
      ].request();

      if (statuses[Permission.locationWhenInUse] == PermissionStatus.granted) {
        completer.complete(true);
      } else {
        JDDialogCommonUtils.showCommontDialog(context, tip,
            title: '系统定位服务已关闭',
            btn1String: "取消",
            btn1Event: () {
              NavigatorUtil.pop(context);
              completer.complete(false);
            },
            btn2String: "确定",
            btn2Event: () {
              CommonChannel.COMMON_CHANNEL.invokeMethod('openOSSettingPage');
              NavigatorUtil.pop(context);
              completer.complete(false);
            });
      }
    } else {
      completer.complete(true);
    }
    return future;
  }

  /// 打开拍照---检查摄像头权限
  static Future<bool> checkPermissionCamera() async {
    PermissionStatus permission = await Permission.camera.status;
    return permission == PermissionStatus.granted;
  }

  /// 检查定位权限
  static Future<bool> checkPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.granted;
  }

  /// 用户拒绝定位权限
  static Future<bool> deniedPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.denied || permission == PermissionStatus.permanentlyDenied;
  }

  /// 检查gps权限
  static Future<bool> checkPermissionGPS() async {
    if (Platform.isAndroid) {
      Map<dynamic, dynamic>? privacySettingMap = await CommonChannel.COMMON_CHANNEL.invokeMethod('getGPSPermission');
      bool isOpen = privacySettingMap?['gps'] ?? false;
      return isOpen;
    }
    return true;
  }

  /// 打开相册---检查存储权限
  static Future<bool> checkPermissionPhotos() async {
    if (Platform.isIOS) {
      PermissionStatus permission = await Permission.photos.status;
      return permission == PermissionStatus.granted;
    }
    if (Platform.isAndroid) {
      PermissionStatus permission = await Permission.storage.status;
      return permission == PermissionStatus.granted;
    }
    return false;
  }

  static bool requestCameraIng = false;

  /// 请求摄像头权限
  static Future<bool> requestPermissionCamera() async {
    logI("请求相机权限");
    if (requestCameraIng) return false;
    requestCameraIng = true;
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
    ].request();
    requestCameraIng = false;
    return statuses[Permission.camera] == PermissionStatus.granted;
  }

  static bool requestPermissionIng = false;

  /// 请求相册权限
  static Future<bool> requestPermissionPhotos() async {
    if (requestPermissionIng) return false;
    requestPermissionIng = true;
    logI("请求相册权限");
    Map<Permission, PermissionStatus> statuses = await [
      Platform.isIOS ? Permission.photos : Permission.storage,
    ].request();
    logI('statuses==$statuses');
    requestPermissionIng = false;
    return statuses[Platform.isIOS ? Permission.photos : Permission.storage] == PermissionStatus.granted;
  }

  /// Android 同时请求拍照和存储权限
  static Future<bool> requestPermissionCameraAndPhotos() async {
    logI("请求相机和存储权限");
    Map<Permission, PermissionStatus> statuses = await [Permission.camera, Permission.storage].request();
    return statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.storage] == PermissionStatus.granted;
  }

  /// 弹出跳转设置的提示框
  static void showPermissionSettingDialog(String content) {
    ToastUtils.openToast("$content，即将跳转权限设置页面~");
    Future.delayed(const Duration(milliseconds: 1000), () {
      openAppSettings();
    });
  }
}
