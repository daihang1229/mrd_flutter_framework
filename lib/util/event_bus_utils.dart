///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/event_bus_utils.dart
/// Description: 简易事件总线工具类，主要用于回调Widget方法
///
part of '../mrd_flutter_framworks.dart';

/// 请求处理回调函数类型定义
///
/// 用于定义事件处理的回调函数类型
/// 接收一个动态类型参数，可以传递任意类型的数据
typedef RequstHandler = void Function(dynamic d);

/// EventBusUtils - 简易事件总线工具类
///
/// 提供一个轻量级的事件总线实现，主要用于回调Widget方法
/// 基于Map实现的发布-订阅模式，支持多订阅者
///
/// 核心功能:
/// - 注册事件处理器
/// - 批量注册事件处理器
/// - 注销事件处理器
/// - 触发事件
/// - 带参数触发事件
///
/// 使用场景:
/// - Widget间通信
/// - 回调Widget方法
/// - 简单的状态同步
class EventBusUtils {
  /// 事件处理器映射表
  ///
  /// 键为事件名称，值为该事件的处理器列表
  static Map<String, List<RequstHandler>>? list;

  /// 获取事件处理器映射表实例
  ///
  /// 如果映射表不存在，则创建一个新的
  ///
  /// 返回值:
  /// - Map<String, List<RequstHandler>> 事件处理器映射表
  static Map<String, List<RequstHandler>> getInstance() {
    list ??= Map();
    return list!;
  }

  /// 注册事件处理器
  ///
  /// 将事件处理器注册到指定的事件键下
  /// 如果事件键不存在，则创建新的处理器列表
  /// 如果事件键已存在，则将处理器添加到现有列表中
  ///
  /// 参数:
  /// - key: String 事件键名
  /// - requstHandle: RequstHandler 事件处理器
  static void register(String key, RequstHandler requstHandle) {
    if (!getInstance().containsKey(key)) {
      List<RequstHandler> requstHandlerList = [];
      requstHandlerList.add(requstHandle);
      getInstance().addAll({key: requstHandlerList});
    } else {
      getInstance()[key]?.add(requstHandle);
    }
  }

  /// 批量注册事件处理器
  ///
  /// 将多个事件处理器一次性注册到指定的事件键下
  /// 如果事件键不存在，则创建新的处理器列表
  /// 如果事件键已存在，则将处理器列表添加到现有列表中
  ///
  /// 参数:
  /// - key: String 事件键名
  /// - requstHandleList: List<RequstHandler> 事件处理器列表
  static void registerHandleList(
      String key, List<RequstHandler> requstHandleList) {
    if (!getInstance().containsKey(key)) {
      getInstance().addAll({key: requstHandleList});
    } else {
      getInstance()[key]?.addAll(requstHandleList);
    }
  }

  /// 注销事件处理器
  ///
  /// 从指定事件键下移除最后一个事件处理器
  /// 如果移除后处理器列表为空，则移除整个事件键
  ///
  /// 参数:
  /// - key: String 事件键名
  static void unRegister(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.removeLast();
//      requstHandleList.clear();
      if (requstHandleList?.length == 0) {
        getInstance().remove(key);
      }
    }
  }

  /// 触发事件
  ///
  /// 调用指定事件键下的所有处理器，传入空字符串作为参数
  ///
  /// 参数:
  /// - key: String 事件键名
  static void callMethod(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.forEach((handle) {
        handle('');
      });
    }
  }

  /// 带参数触发事件
  ///
  /// 调用指定事件键下的所有处理器，传入指定参数
  ///
  /// 参数:
  /// - key: String 事件键名
  /// - d: dynamic 传递给处理器的参数
  static void callMethodResult(String key, dynamic d) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.forEach((handle) {
        handle(d);
      });
    }
  }
}
