/// Author: zhangwanyu12
/// Date: 2026/01/05
/// Description: 应用更新引导视图模型，负责下载按钮显示与资源路径提供。

import 'dart:io';

import 'package:base_network/constants/env_constants.dart';
import 'package:get/get.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// 应用更新引导视图模型，负责应用信息与下载按钮展示逻辑
class AppUpgradeGuideVM extends GetxController {
  /// 构造函数，创建视图模型实例
  AppUpgradeGuideVM();

  /// 获取当前渠道对应的应用图标路径
  String getAppIcon() {
    // 判断是否为京管家渠道
    if (CommonChannel.appId == EnvConstants.jdHelpAppId) {
      // 返回京管家应用图标路径
      return 'resources/base_icon_jgj_app.png';
    } else {
      // 返回司机端应用图标路径
      return 'resources/base_icon_driver_app.png';
    }
  }

  /// 获取当前渠道对应的应用名称
  String getAppName() {
    // 判断是否为京管家渠道
    if (CommonChannel.appId == EnvConstants.jdHelpAppId) {
      // 返回京管家名称
      return '京管家';
    } else {
      // 返回司机端名称
      return '京驿货车';
    }
  }

  /// 获取当前渠道对应的下载二维码路径
  String getQrImagePath() {
    // 判断是否为京管家渠道
    if (CommonChannel.appId == EnvConstants.jdHelpAppId) {
      // 返回京管家下载二维码路径
      return 'resources/base_jgj_download_qr_code.png';
    } else {
      // 返回司机端下载二维码路径
      return 'resources/base_driver_download_qr_code.png';
    }
  }

  /// 下载按钮点击回调
  void onDownloadTap() {
    // 判断渠道是否为京管家且运行平台为Android
    if (CommonChannel.appId == EnvConstants.jdHelpAppId && Platform.isAndroid) {
      // 安卓京管家渠道调用检查更新方法
      CommonChannel.checkAppVersions();
    } else {
      // 其他渠道调用升级方法
      CommonChannel.upgradeAppVersion(CommonChannel.appId);
    }
  }
}
