///
/// Author: liyanjun43@jd.com
/// Date: 2021-07-29 16:07:55
/// FilePath: /mrd_flutter_framworks/lib/common/event_sink_bean.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class EventSinkBean {
  String? moduleName;
  int? code;
  dynamic data;

  EventSinkBean.fromJson(Map<String, dynamic> json)
      : moduleName = json['moduleName'],
        code = json['code'],
        data = json['data'];
}
