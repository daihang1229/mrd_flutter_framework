///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/util/event_bus_util.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;


///发送Event
fireEvent(event){
  EventBusUtil.getInstance().fire(event);
}

class EventBusUtil {
  EventBusUtil._();

  static EventBus _instance;

  static EventBus getInstance() {
    if (_instance == null) {
      _instance = EventBus(sync: true);
    }
    return _instance;
  }
}