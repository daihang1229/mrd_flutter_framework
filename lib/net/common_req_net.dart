import 'dart:convert';

import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/base_net.dart';

class CommonApiRequest {
  /// 网关日志接口
  static const printBizLogUrl = "/api/AppDriverApi/printBizLog";

  /// 网关打印日志
  /// eid: 事件id
  /// des: 描述
  /// ext: 扩展参数
  static void printBizLog(
      {required String eid, String? des, Map<String, dynamic>? ext}) async {
    try {
      String paramsString = "{'eid': '$eid', 'des': '$des', 'ext': '${jsonEncode(ext)}'}";
      await BaseNet<bool>.trackIndividualDriver()
          .method(printBizLogUrl)
          .addParam(CommonChannel.pin)
          .addParam([
        {
          'columnList': [
            paramsString
          ],
        }
      ]).request();
    } catch (e) {}
  }
}
