import 'dart:collection';

import 'bean/route_record.dart';


/// Flutter路由记录器引擎
/// 用于记录和管理应用的路由历史，最多存储15个页面记录
class FlutterRouteRecorderEngine {

  /// 单例模式
  static FlutterRouteRecorderEngine? _instance;
  static FlutterRouteRecorderEngine get instance => _instance ??= FlutterRouteRecorderEngine._();
  
  FlutterRouteRecorderEngine._();

  /// 最大存储页面数量
  static const int _maxRouteCount = 15;
  
  /// 路由历史记录队列，使用双端队列实现FIFO
  final Queue<RouteRecord> _routeHistory = Queue<RouteRecord>();
  
  /// 路由变化回调函数列表
  final List<Function(RouteRecord record, List<RouteRecord> history)> _listeners = [];

  /// 启动路由记录器
  void start() {
    // 清空历史记录
    _routeHistory.clear();
    print('FlutterRouteRecorderEngine start');
  }

  /// 关闭路由记录器
  void stop(){
    _routeHistory.clear();
    print('FlutterRouteRecorderEngine stop');
  }

  /// 记录路由进入
  /// [routeName] 路由名称
  /// [parameters] 可选参数
  void recordRouteEnter(String routeName, {Map<String, dynamic>? parameters}) {
    _recordRoute(routeName, RouteActionType.enter, parameters: parameters);
  }

  /// 记录路由退出
  /// [routeName] 路由名称
  /// [parameters] 可选参数
  void recordRouteExit(String routeName, {Map<String, dynamic>? parameters}) {
    _recordRoute(routeName, RouteActionType.exit, parameters: parameters);
  }

  /// 记录路由替换
  /// [routeName] 路由名称
  /// [parameters] 可选参数
  void recordRouteReplace(String routeName, {Map<String, dynamic>? parameters}) {
    _recordRoute(routeName, RouteActionType.replace, parameters: parameters);
  }

  /// 内部记录路由方法
  void _recordRoute(String routeName, RouteActionType actionType, {Map<String, dynamic>? parameters}) {
    if (routeName.isEmpty) return;
    
    // 创建路由记录
    final record = RouteRecord(
      routeName: routeName,
      actionType: actionType,
    );
    
    // 如果队列已满，移除最旧的记录
    if (_routeHistory.length >= _maxRouteCount) {
      _routeHistory.removeFirst();
    }
    
    // 添加新记录到队列末尾
    _routeHistory.addLast(record);

    // 当前路由

    // 通知监听器
    _notifyListeners(record, getRouteHistory());
    
    print('Route ${actionType.name}: $routeName, History count: ${_routeHistory.length}');
  }



  /// 获取路由历史记录列表
  /// 返回按时间顺序排列的路由记录列表（最新的在最后）
  List<RouteRecord> getRouteHistory() {
    return _routeHistory.toList();
  }

  /// 获取带进出状态的格式化历史字符串
  List<String> getFormattedRouteHistory() {
    return _routeHistory.map((record) {
      String action;
      switch (record.actionType) {
        case RouteActionType.enter:
          action = 'enter';
          break;
        case RouteActionType.exit:
          action = 'exit';
          break;
        case RouteActionType.replace:
          action = 'replace';
          break;
      }
      return '${record.routeName}($action)';
    }).toList();
  }

  /// 获取单行格式的路由历史
  String getRouteHistoryString({String separator = ' -> '}) {
    final formatted = getFormattedRouteHistory();
    return formatted.join(separator);
  }

  /// 获取路由名称历史列表（兼容旧版本）
  /// 返回按时间顺序排列的路由名称列表（最新的在最后）
  List<String> getRouteNameHistory() {
    return _routeHistory.map((record) => record.routeName).toList();
  }

  /// 获取最近的N个路由记录
  /// [count] 要获取的记录数量
  List<RouteRecord> getRecentRoutes(int count) {
    if (count <= 0) return [];
    
    final history = _routeHistory.toList();
    final startIndex = history.length > count ? history.length - count : 0;
    return history.sublist(startIndex);
  }

  /// 获取指定类型的路由记录
  /// [actionType] 操作类型
  List<RouteRecord> getRoutesByType(RouteActionType actionType) {
    return _routeHistory.where((record) => record.actionType == actionType).toList();
  }

  /// 获取指定路由名称的所有记录
  /// [routeName] 路由名称
  List<RouteRecord> getRoutesByName(String routeName) {
    return _routeHistory.where((record) => record.routeName == routeName).toList();
  }

  /// 获取上一个路由记录
  RouteRecord? getPreviousRouteRecord() {
    if (_routeHistory.length < 2) return null;
    final history = _routeHistory.toList();
    return history[history.length - 2];
  }

  /// 获取上一个路由名称（兼容旧版本）
  String? getPreviousRoute() {
    final record = getPreviousRouteRecord();
    return record?.routeName;
  }

  /// 检查是否包含指定路由
  /// [routeName] 要检查的路由名称
  bool containsRoute(String routeName) {
    return _routeHistory.any((record) => record.routeName == routeName);
  }

  /// 获取当前活跃的路由列表
  /// 返回所有已进入但未退出的路由
  List<String> getActiveRoutes() {
    final activeRoutes = <String>[];
    final routeStatus = <String, bool>{};
    
    for (final record in _routeHistory) {
      if (record.actionType == RouteActionType.enter || record.actionType == RouteActionType.replace) {
        routeStatus[record.routeName] = true;
      } else if (record.actionType == RouteActionType.exit) {
        routeStatus[record.routeName] = false;
      }
    }
    
    routeStatus.forEach((routeName, isActive) {
      if (isActive) {
        activeRoutes.add(routeName);
      }
    });
    
    return activeRoutes;
  }

  /// 清空路由历史记录
  void clearHistory() {
    _routeHistory.clear();
    print('Route history cleared');
  }

  /// 移除指定路由的所有记录
  /// [routeName] 要移除的路由名称
  int removeRouteRecords(String routeName) {
    int removedCount = 0;
    _routeHistory.removeWhere((record) {
      if (record.routeName == routeName) {
        removedCount++;
        return true;
      }
      return false;
    });
    
    return removedCount;
  }

  /// 添加路由变化监听器
  /// [listener] 监听器函数，参数为(路由记录, 历史记录列表)
  void addListener(Function(RouteRecord record, List<RouteRecord> history) listener) {
    _listeners.add(listener);
  }

  /// 移除路由变化监听器
  /// [listener] 要移除的监听器函数
  void removeListener(Function(RouteRecord record, List<RouteRecord> history) listener) {
    _listeners.remove(listener);
  }

  /// 通知所有监听器
  void _notifyListeners(RouteRecord record, List<RouteRecord> history) {
    for (final listener in _listeners) {
      try {
        listener(record, history);
      } catch (e) {
        print('Error in route listener: $e');
      }
    }
  }

  /// 获取路由统计信息
  Map<String, dynamic> getStatistics() {
    final history = _routeHistory.toList();
    final routeCount = <String, int>{};
    final actionCount = <String, int>{};
    
    // 统计每个路由的访问次数和操作类型
    for (final record in history) {
      routeCount[record.routeName] = (routeCount[record.routeName] ?? 0) + 1;
      actionCount[record.actionType.name] = (actionCount[record.actionType.name] ?? 0) + 1;
    }
    
    return {
      'totalRecords': history.length,
      'uniqueRoutes': routeCount.length,
      'activeRoutes': getActiveRoutes(),
      'routeCount': routeCount,
      'actionCount': actionCount,
      'maxCapacity': _maxRouteCount,
      'remainingCapacity': _maxRouteCount - history.length,
    };
  }

  /// 导出路由历史为JSON格式
  Map<String, dynamic> exportHistory() {
    return {
      'history': _routeHistory.map((record) => record.toJson()).toList(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'maxCapacity': _maxRouteCount,
    };
  }



  /// 打印当前路由历史（用于调试）
  void printHistory() {
    print('=== Route History (${_routeHistory.length}/$_maxRouteCount) ===');
    final history = _routeHistory.toList();
    for (int i = 0; i < history.length; i++) {
      final record = history[i];
      print('${i + 1}. ${record.toString()}');
    }
    print('Active Routes: ${getActiveRoutes().join(', ')}');
    print('========================================');
  }

  /// 兼容旧版本的方法
  @Deprecated('Use recordRouteEnter instead')
  void recordRoute(String routeName) {
    recordRouteEnter(routeName);
  }
}