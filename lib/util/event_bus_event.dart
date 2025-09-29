///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/event_bus_event.dart
/// Description: 事件总线事件定义，提供事件数据传递的基础结构
///
import 'package:flutter/services.dart';
import 'package:mrd_flutter_framworks/constant/enum.dart';

/// EventBusData - 事件总线数据基类
///
/// 提供事件总线传递数据的基础结构，支持泛型类型
/// 包含事件ID和事件数据两个基本属性
///
/// 泛型参数:
/// - T: 事件数据类型
///
/// 核心属性:
/// - id: 事件标识符，用于区分不同事件
/// - data: 事件携带的数据
///
/// 使用场景:
/// - 组件间通信
/// - 跨页面数据传递
/// - 解耦业务逻辑
class EventBusData<T> {
  /// 事件标识符
  String? id;

  /// 事件携带的数据
  T data;

  /// 构造函数
  ///
  /// 参数:
  /// - id: String? 事件标识符
  /// - data: T 事件携带的数据
  EventBusData(this.id, this.data);
}

/// NativeCallFlutterEvent - 原生调用Flutter事件
///
/// 用于原生代码（Android/iOS）向Flutter发送事件和数据
/// 继承自EventBusData，数据类型为MethodCall
///
/// 核心功能:
/// - 封装原生向Flutter的方法调用
/// - 提供统一的事件处理机制
///
/// 使用场景:
/// - 原生功能调用Flutter
/// - 原生向Flutter传递数据
/// - 原生通知Flutter状态变化
class NativeCallFlutterEvent extends EventBusData<dynamic> {
  /// 构造函数
  ///
  /// 参数:
  /// - id: String? 事件标识符，可选
  /// - data: MethodCall 原生方法调用对象，包含方法名和参数
  NativeCallFlutterEvent({String? id, required MethodCall data}) : super(id, data);
}

/// FlutterToFlutterEvent - 用于跨项目的 flutter 的消息通信，防止相互依赖的场景
///
/// 核心功能:
/// - 封装跨项目 flutter 的消息通信
/// - 提供统一的事件处理机制
///
/// 使用场景:
/// - 子项目要跳主项目的页面
/// - 两个项目页面的相互跳转
class FlutterToFlutterEvent {
  /// - id: EventBusPublicKey? 事件标识符 如 [EventBusPublicKey.jumpToPage]
  final EventBusPublicKey? id;

  /// - data: Map? Map数据类型，事件携带的参数，需确保发送/接收方类型一致
  final Map? data;

  /// 构造函数
  FlutterToFlutterEvent({required this.id, required this.data});
}
