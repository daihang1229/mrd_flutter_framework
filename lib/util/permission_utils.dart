import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:permission_handler/permission_handler.dart';

import '../base/config.dart';
import '../mrd_flutter_framworks.dart';

/// PermissionUtils - 权限管理工具类
///
/// 提供各种系统权限的检查、申请和处理功能，支持Android和iOS平台。
/// 基于permission_handler库实现，提供友好的权限申请流程和用户提示。
///
/// 核心功能：
/// - 定位权限检查与申请
/// - 相机权限检查与申请
/// - 相册/存储权限检查与申请
/// - GPS状态检查
/// - 权限设置页面跳转
/// - 权限提示对话框
///
/// 使用示例：
/// ```dart
/// // 检查相机权限
/// bool hasPermission = await PermissionUtils.checkPermissionCamera();
///
/// // 申请相机权限
/// bool granted = await PermissionUtils.requestPermissionCamera();
///
/// // 检查定位权限并提示
/// bool locationReady = await PermissionUtils.checkTaskLocationStatus();
/// ```
class PermissionUtils {
  /// 弹出权限详情提示对话框
  ///
  /// 显示权限说明对话框，通常用于权限被拒绝后的提示
  ///
  /// 参数:
  /// - context: BuildContext 上下文对象
  /// - content: String 提示内容
  /// - btn2Event: Function 按钮点击回调
  /// - btn2EventFunctionWithContext: bool 回调函数是否需要context参数
  static void showPermissionDetailDialog(
      BuildContext context, String content, Function btn2Event,
      {bool btn2EventFunctionWithContext = false}) {
    JDDialogCommonUtils.showCommontDialog(context, content,
        btn2String: '我知道了',
        showLeftBtn: false,
        btn2Event: btn2Event,
        btn2EventFunctionWithContext: btn2EventFunctionWithContext);
  }

  /// 检查任务定位权限
  ///
  /// 检查GPS和定位权限状态，如果未开启则显示提示对话框
  ///
  /// 参数:
  /// - tip: String 提示文本，默认为定位服务开启提示
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
  static Future<bool> checkTaskLocationStatus(
      {String tip = '请您开启定位服务，以便获取您的轨迹定位'}) async {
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

  /// 检查摄像头权限
  ///
  /// 检查应用是否有使用设备摄像头的权限
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
  static Future<bool> checkPermissionCamera() async {
    PermissionStatus permission = await Permission.camera.status;
    return permission == PermissionStatus.granted;
  }

  /// 检查定位权限
  ///
  /// 检查应用是否有使用设备位置信息的权限
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
  static Future<bool> checkPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.granted;
  }

  /// 检查用户是否拒绝了定位权限
  ///
  /// 判断定位权限是否被用户拒绝或永久拒绝
  ///
  /// 返回值:
  /// - Future<bool> 权限是否被拒绝
  static Future<bool> deniedPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.denied ||
        permission == PermissionStatus.permanentlyDenied;
  }

  /// 检查GPS是否开启
  ///
  /// 检查设备的GPS定位服务是否已开启
  /// 仅Android平台需要单独检查GPS状态
  ///
  /// 返回值:
  /// - Future<bool> GPS是否已开启
  static Future<bool> checkPermissionGPS() async {
    if (Platform.isAndroid) {
      Map<dynamic, dynamic>? privacySettingMap =
          await CommonChannel.COMMON_CHANNEL.invokeMethod('getGPSPermission');
      bool isOpen = privacySettingMap?['gps'] ?? false;
      return isOpen;
    }
    return true;
  }

  /// 检查相册/存储权限
  ///
  /// 检查应用是否有访问相册(iOS)或存储(Android)的权限
  /// 根据平台不同请求不同的权限
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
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

  /// 标记相机权限请求状态，防止重复请求
  static bool requestCameraIng = false;

  /// 请求摄像头权限
  ///
  /// 向用户请求使用设备摄像头的权限
  /// 使用标志位防止重复请求
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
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

  /// 标记相册/存储权限请求状态，防止重复请求
  static bool requestPermissionIng = false;

  /// 请求相册/存储权限
  ///
  /// 向用户请求访问相册(iOS)或存储(Android)的权限
  /// 根据平台不同请求不同的权限
  /// 使用标志位防止重复请求
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
  static Future<bool> requestPermissionPhotos() async {
    if (requestPermissionIng) return false;
    requestPermissionIng = true;
    logI("请求相册权限");
    Map<Permission, PermissionStatus> statuses = await [
      Platform.isIOS ? Permission.photos : Permission.storage,
    ].request();
    logI('statuses==$statuses');
    requestPermissionIng = false;
    return statuses[Platform.isIOS ? Permission.photos : Permission.storage] ==
        PermissionStatus.granted;
  }

  /// Android平台同时请求拍照和存储权限
  ///
  /// 在Android平台上，拍照功能通常需要同时具备相机和存储权限
  /// 此方法一次性请求两种权限
  ///
  /// 返回值:
  /// - Future<bool> 两种权限是否都已授予
  static Future<bool> requestPermissionCameraAndPhotos() async {
    logI("请求相机和存储权限");
    Map<Permission, PermissionStatus> statuses =
        await [Permission.camera, Permission.storage].request();
    return statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.storage] == PermissionStatus.granted;
  }

  /// 显示权限设置提示并跳转到系统设置页面
  ///
  /// 当权限被永久拒绝时，显示提示并引导用户前往系统设置页面手动开启权限
  ///
  /// 参数:
  /// - content: String 提示内容
  static void showPermissionSettingDialog(String content) {
    ToastUtils.openToast("$content，即将跳转权限设置页面~");
    Future.delayed(const Duration(milliseconds: 1000), () {
      openAppSettings();
    });
  }
}
