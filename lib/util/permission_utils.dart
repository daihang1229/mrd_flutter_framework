///
/// Author: liyanjun43@jd.com
/// Date: 2021-04-21 14:39:44
/// FilePath: /mrd_flutter_framworks/lib/util/permission_utils.dart
/// Description: 权限工具类，提供设备权限检查和请求功能
///
import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../base/config.dart';
import '../mrd_flutter_framworks.dart';

/// PermissionUtils - 权限工具类
///
/// 提供设备权限检查和请求功能，包括定位、相机、相册等权限
/// 基于permission_handler包实现，提供统一的权限处理接口
///
/// 核心功能:
/// - 权限检查
/// - 权限请求
/// - 权限设置引导
/// - 定位服务检查
///
/// 使用场景:
/// - 应用启动时权限检查
/// - 功能使用前权限验证
/// - 引导用户开启权限
class PermissionUtils {

  /// 定位权限请求状态标记，防止重复请求
  static bool requestLocation = false;

  /// 显示权限详情对话框
  ///
  /// 当权限被拒绝时，显示引导用户前往设置的对话框
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - content: String 对话框内容文本
  /// - btn2Event: Function 确认按钮回调函数
  /// - btn2EventFunctionWithContext: bool 确认按钮回调是否需要上下文参数，默认为false
  static void showPermissionDetailDialog(BuildContext context, String content, Function btn2Event,
      {bool btn2EventFunctionWithContext = false}) {
    JDDialogCommonUtils.showCommontDialog(context, content,
        btn2String: '我知道了',
        showLeftBtn: false,
        btn2Event: btn2Event,
        btn2EventFunctionWithContext: btn2EventFunctionWithContext);
  }

  /// 检查任务定位权限
  ///
  /// 检查并请求定位权限，如果权限未授予，则显示引导对话框
  ///
  /// 参数:
  /// - tip: String 提示文本，默认为"请您开启定位服务，以便获取您的轨迹定位"
  ///
  /// 返回值:
  /// - Future<bool> 权限是否已授予
  ///
  /// 使用示例:
  /// ```dart
  /// bool hasPermission = await PermissionUtils.checkTaskLocationStatus();
  /// if (hasPermission) {
  ///   // 执行需要定位权限的操作
  /// }
  /// ```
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
      if (requestLocation) {
        return false;
      }
      requestLocation = true;
      Map<Permission, PermissionStatus> statuses = await [
        Permission.locationWhenInUse,
      ].request();
      requestLocation = false;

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

  /// 检查相机权限
  ///
  /// 检查应用是否有相机使用权限
  ///
  /// 返回值:
  /// - Future<bool> 是否有相机权限
  static Future<bool> checkPermissionCamera() async {
    PermissionStatus permission = await Permission.camera.status;
    return permission == PermissionStatus.granted;
  }

  /// 检查定位权限
  ///
  /// 检查应用是否有定位权限
  ///
  /// 返回值:
  /// - Future<bool> 是否有定位权限
  static Future<bool> checkPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.granted;
  }

  /// 检查用户是否拒绝定位权限
  ///
  /// 检查用户是否拒绝了定位权限请求
  ///
  /// 返回值:
  /// - Future<bool> 用户是否拒绝了定位权限
  static Future<bool> deniedPermissionLocation() async {
    PermissionStatus permission = await Permission.locationWhenInUse.status;
    return permission == PermissionStatus.denied || permission == PermissionStatus.permanentlyDenied;
  }

  /// 检查GPS权限
  ///
  /// 检查设备GPS服务是否开启
  /// 在Android上通过原生通道获取GPS状态，iOS上默认返回true
  ///
  /// 返回值:
  /// - Future<bool> GPS服务是否开启
  static Future<bool> checkPermissionGPS() async {
    if (Platform.isAndroid) {
      Map<dynamic, dynamic>? privacySettingMap = await CommonChannel.COMMON_CHANNEL.invokeMethod('getGPSPermission');
      bool isOpen = privacySettingMap?['gps'] ?? false;
      return isOpen;
    }
    return true;
  }

  /// 检查相册权限
  ///
  /// 检查应用是否有访问相册的权限
  /// 根据平台不同调用不同的权限检查
  ///
  /// 返回值:
  /// - Future<bool> 是否有相册权限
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

  /// 相机权限请求状态标记
  static bool requestCameraIng = false;

  /// 请求相机权限
  ///
  /// 请求应用相机使用权限
  /// 包含防重复请求逻辑
  ///
  /// 返回值:
  /// - Future<bool> 权限请求是否成功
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

  /// 权限请求状态标记
  static bool requestPermissionIng = false;

  /// 请求相册权限
  ///
  /// 请求应用访问相册的权限
  /// 包含防重复请求逻辑
  ///
  /// 返回值:
  /// - Future<bool> 权限请求是否成功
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

  /// 同时请求相机和存储权限（Android）
  ///
  /// 在Android平台上同时请求相机和存储权限
  ///
  /// 返回值:
  /// - Future<bool> 两项权限是否都已授予
  static Future<bool> requestPermissionCameraAndPhotos() async {
    logI("请求相机和存储权限");
    Map<Permission, PermissionStatus> statuses = await [Permission.camera, Permission.storage].request();
    return statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.storage] == PermissionStatus.granted;
  }

  /// 显示权限设置对话框
  ///
  /// 显示提示并跳转到系统权限设置页面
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
