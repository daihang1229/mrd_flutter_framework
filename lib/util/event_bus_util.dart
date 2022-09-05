part of jd.mrd_flutter_frameworks;

class EventBusUtil {
  EventBusUtil._();

  static EventBus? _instance;

  static EventBus getInstance() {
    if (_instance == null) {
      _instance = EventBus(sync: true);
    }
    return _instance!;
  }
}
