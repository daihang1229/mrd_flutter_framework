part of jd.mrd_flutter_frameworks;

/// 请求处理器函数类型定义
/// 接收一个动态类型参数并且没有返回值的函数
typedef RequstHandler = void Function(dynamic d);

/// EventBusUtils - 简易事件总线工具类
///
/// 提供轻量级的事件注册、注销和触发机制，主要用于Widget间的方法回调。
/// 与标准EventBus不同，此工具类使用Map存储回调函数列表，按键值(key)进行分组管理。
///
/// 核心功能：
/// - 按键值注册回调函数
/// - 批量注册回调函数
/// - 注销回调函数
/// - 触发回调（带参数或不带参数）
///
/// 使用示例：
/// ```dart
/// // 注册回调
/// EventBusUtils.register('refresh_list', (data) {
///   print('刷新列表: $data');
/// });
///
/// // 触发回调
/// EventBusUtils.callMethodResult('refresh_list', {'page': 1});
///
/// // 注销回调
/// EventBusUtils.unRegister('refresh_list');
/// ```
class EventBusUtils {
  /// 存储回调函数的Map，键为字符串，值为回调函数列表
  static Map<String, List<RequstHandler>>? list;

  /// 获取回调函数Map实例
  ///
  /// 如果实例不存在则创建新实例
  ///
  /// 返回值:
  /// - Map<String, List<RequstHandler>> 回调函数Map
  static Map<String, List<RequstHandler>> getInstance() {
    list ??= Map();
    return list!;
  }

  /// 注册单个回调函数
  ///
  /// 将回调函数按键值添加到回调列表中，如果键不存在则创建新列表
  ///
  /// 参数:
  /// - key: String 回调函数的键值标识
  /// - requstHandle: RequstHandler 回调函数
  static void register(String key, RequstHandler requstHandle) {
    if (!getInstance().containsKey(key)) {
      List<RequstHandler> requstHandlerList = [];
      requstHandlerList.add(requstHandle);
      getInstance().addAll({key: requstHandlerList});
    } else {
      getInstance()[key]?.add(requstHandle);
    }
  }

  /// 批量注册回调函数
  ///
  /// 将回调函数列表按键值添加到回调Map中
  ///
  /// 参数:
  /// - key: String 回调函数的键值标识
  /// - requstHandleList: List<RequstHandler> 回调函数列表
  static void registerHandleList(
      String key, List<RequstHandler> requstHandleList) {
    if (!getInstance().containsKey(key)) {
      getInstance().addAll({key: requstHandleList});
    } else {
      getInstance()[key]?.addAll(requstHandleList);
    }
  }

  /// 注销回调函数
  ///
  /// 移除指定键值的最后一个回调函数，如果列表为空则移除该键
  ///
  /// 参数:
  /// - key: String 回调函数的键值标识
  static void unRegister(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.removeLast();
      // requstHandleList.clear(); // 注释掉的代码，原本是清空整个列表
      if (requstHandleList?.length == 0) {
        getInstance().remove(key);
      }
    }
  }

  /// 触发指定键值的所有回调函数（无参数）
  ///
  /// 使用空字符串作为参数调用所有回调函数
  ///
  /// 参数:
  /// - key: String 回调函数的键值标识
  static void callMethod(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.forEach((handle) {
        handle('');
      });
    }
  }

  /// 触发指定键值的所有回调函数（带参数）
  ///
  /// 使用指定参数调用所有回调函数
  ///
  /// 参数:
  /// - key: String 回调函数的键值标识
  /// - d: dynamic 传递给回调函数的参数
  static void callMethodResult(String key, dynamic d) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler>? requstHandleList = getInstance()[key];
      requstHandleList?.forEach((handle) {
        handle(d);
      });
    }
  }
}
