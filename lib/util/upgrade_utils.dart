import 'package:get/get.dart';
import 'package:mrd_flutter_framworks/base/config.dart';
import 'package:mrd_flutter_framworks/page/guide/app_upgrade_guide_page.dart';

import '../mrd_flutter_framworks.dart';

/// 升级工具类
class UpgradeUtils {
  /// 展示低版本卡控弹窗
  static void showLowVersionCheckDialog({required String content}) {
    // 若应用尚未建立全局 context（如启动早期），避免抛异常，直接返回
    if (comNavigatorKey.currentContext == null) {
      return;
    }
    showJDLAlert(
      context: comNavigatorKey.currentContext,
      content: content,
      actions: [
        // 取消按钮，仅关闭弹窗
        JDLAlertAction(title: '取消'),
        // 主行动按钮，引导用户跳转升级指引页
        JDLAlertAction(
          title: '去更新',
          isPrimary: true,
          onPressed: () {
            // 跳转至升级指引页面
            Get.to(const AppUpgradeGuidePage());
          },
        ),
      ],
    );
  }
}
