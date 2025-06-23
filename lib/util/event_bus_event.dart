import 'package:flutter/services.dart';

/// EventBusData - 事件总线数据基类
///
/// 定义事件总线传递的数据模型基类，支持泛型，可传递任意类型的数据。
/// 每个事件包含一个可选的ID标识和具体的数据内容。
///
/// 核心功能：
/// - 提供事件ID标识
/// - 支持泛型数据传递
/// - 作为所有事件数据类型的基类
///
/// 使用示例：
/// ```dart
/// // 创建字符串类型的事件数据
/// var stringEvent = EventBusData<String>("event_id", "事件内容");
///
/// // 创建自定义对象类型的事件数据
/// var userEvent = EventBusData<User>("user_event", userObject);
/// ```
class EventBusData<T> {
  /// 事件ID，用于标识事件类型或来源
  String? id;

  /// 事件携带的数据，类型由泛型T决定
  T data;

  /// 构造函数
  ///
  /// 参数:
  /// - id: String? 事件ID，可选
  /// - data: T 事件数据，必需
  EventBusData(this.id, this.data);
}

/// NativeCallFlutterEvent - 原生平台调用Flutter事件
///
/// 专用于原生平台(Android/iOS)向Flutter发送事件的数据模型。
/// 继承自EventBusData，数据类型为dynamic，实际使用MethodCall传递方法调用信息。
///
/// 核心功能：
/// - 封装原生平台向Flutter的方法调用
/// - 提供标准化的原生-Flutter通信模型
///
/// 使用示例：
/// ```dart
/// // 创建原生调用Flutter的事件
/// var nativeEvent = NativeCallFlutterEvent(
///   id: "native_call",
///   data: MethodCall("methodName", {"param": "value"})
/// );
///
/// // 在事件处理中获取方法名和参数
/// void handleEvent(NativeCallFlutterEvent event) {
///   String method = event.data.method;
///   Map arguments = event.data.arguments;
/// }
/// ```
class NativeCallFlutterEvent extends EventBusData<dynamic> {
  /// 构造函数
  ///
  /// 参数:
  /// - id: String? 事件ID，可选
  /// - data: MethodCall 原生方法调用对象，包含方法名和参数
  NativeCallFlutterEvent({String? id, required MethodCall data})
      : super(id, data);
}
