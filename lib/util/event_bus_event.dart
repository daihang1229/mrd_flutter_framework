import 'package:flutter/services.dart';

class EventBusData<T> {
  String? id;
  T data;

  EventBusData(this.id, this.data);
}

//
///原生通知flutter事件
class NativeCallFlutterEvent extends EventBusData<dynamic> {
  NativeCallFlutterEvent({String? id, required MethodCall data}) : super(id, data);
}
