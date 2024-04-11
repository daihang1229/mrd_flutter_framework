import 'package:event_bus/event_bus.dart';

class EventBusUtil {
  EventBusUtil._();

  static EventBus? _instance;

  static EventBus getInstance() {
    _instance ??= EventBus(sync: true);
    return _instance!;
  }
}
