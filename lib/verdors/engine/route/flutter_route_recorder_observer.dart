import 'package:flutter/material.dart';
import 'flutter_route_recorder_engine.dart';

/// Flutter路由记录器观察器 需要路由模式
/// 自动监听路由变化并记录到路由记录器引擎中
class FlutterRouteRecorderObserver extends RouteObserver<PageRoute> {
  
  /// 是否启用调试日志
  final bool enableDebugLog;
  
  /// 是否记录参数信息
  final bool recordParameters;

  FlutterRouteRecorderObserver({
    this.enableDebugLog = false,
    this.recordParameters = false,
  });

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    
    final routeName = _getRouteName(route);
    if (routeName.isNotEmpty) {
      // 记录新路由进入
      final parameters = recordParameters ? _buildEnterParameters(route, previousRoute) : null;
      FlutterRouteRecorderEngine.instance.recordRouteEnter(routeName, parameters: parameters);
      
      if (enableDebugLog) {
        _debugLog('PUSH', routeName, previousRoute != null ? _getRouteName(previousRoute) : null);
      }
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    
    // 先记录旧路由退出
    if (oldRoute != null) {
      final oldRouteName = _getRouteName(oldRoute);
      if (oldRouteName.isNotEmpty) {
        final parameters = recordParameters ? _buildExitParameters(oldRoute, newRoute) : null;
        FlutterRouteRecorderEngine.instance.recordRouteExit(oldRouteName, parameters: parameters);
        
        if (enableDebugLog) {
          _debugLog('REPLACE_EXIT', oldRouteName, newRoute != null ? _getRouteName(newRoute) : null);
        }
      }
    }
    
    // 再记录新路由替换
    if (newRoute != null) {
      final newRouteName = _getRouteName(newRoute);
      if (newRouteName.isNotEmpty) {
        final parameters = recordParameters ? _buildReplaceParameters(newRoute, oldRoute) : null;
        FlutterRouteRecorderEngine.instance.recordRouteReplace(newRouteName, parameters: parameters);
        
        if (enableDebugLog) {
          _debugLog('REPLACE_ENTER', newRouteName, oldRoute != null ? _getRouteName(oldRoute) : null);
        }
      }
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    
    final routeName = _getRouteName(route);
    if (routeName.isNotEmpty) {
      // 记录路由退出
      final parameters = recordParameters ? _buildExitParameters(route, previousRoute) : null;
      FlutterRouteRecorderEngine.instance.recordRouteExit(routeName, parameters: parameters);
      
      if (enableDebugLog) {
        _debugLog('POP', routeName, previousRoute != null ? _getRouteName(previousRoute) : null);
      }
    }
  }

  /// 获取路由名称 - 增强版，支持未注册路由的页面名称提取
  String _getRouteName(Route<dynamic> route) {
    if (enableDebugLog) {
      print("====> Route Debug Info: $route");
      print("====> Route Type: ${route.runtimeType}");
      print("====> Route Settings: ${route.settings}");
    }
    
    // 优先使用设置的路由名称
    if (route.settings.name != null && route.settings.name!.isNotEmpty) {
      return route.settings.name!;
    }
    
    // 尝试从路由中提取实际的页面类型名称
    final pageName = _extractPageNameFromRoute(route);
    if (pageName.isNotEmpty) {
      return pageName;
    }
    
    // 最后使用路由类型名称
    final typeName = route.runtimeType.toString();
    return typeName.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  /// 从路由中提取页面名称 - 专门处理直接push的页面
  String _extractPageNameFromRoute(Route<dynamic> route) {
    try {
      // 方式1: 从路由的toString()中提取信息
      final routeString = route.toString();
      if (enableDebugLog) {
        print("====> Route toString: $routeString");
      }
      
      // 尝试从MaterialPageRoute或CupertinoPageRoute的toString中提取页面信息
      // 通常格式类似: MaterialPageRoute<Null>(RouteSettings("/", null), animation: AnimationController#xxxxx...)
      final settingsMatch = RegExp(r'RouteSettings\("([^"]*)"').firstMatch(routeString);
      if (settingsMatch != null && settingsMatch.group(1)!.isNotEmpty) {
        return settingsMatch.group(1)!;
      }
      
      // 方式2: 检查路由参数中是否包含页面信息
      if (route.settings.arguments != null) {
        final args = route.settings.arguments;
        if (enableDebugLog) {
          print("====> Route Arguments: $args");
        }
        
        if (args is Map) {
          // 检查是否有页面名称相关的键
          for (final key in ['pageName', 'page', 'name', 'title']) {
            if (args.containsKey(key)) {
              return args[key].toString();
            }
          }
        }
      }
      
      // 方式3: 尝试通过反射获取页面Widget类型（仅在debug模式下）
      if (enableDebugLog) {
        final pageInfo = _tryExtractPageWidget(route);
        if (pageInfo.isNotEmpty) {
          return pageInfo;
        }
      }
      
      // 方式4: 基于路由类型生成友好名称
      if (route is MaterialPageRoute) {
        return 'MaterialPage_${DateTime.now().millisecondsSinceEpoch % 10000}';
      } else if (route.runtimeType.toString().contains('CupertinoPageRoute')) {
        return 'CupertinoPage_${DateTime.now().millisecondsSinceEpoch % 10000}';
      }
      
      return '';
    } catch (e) {
      if (enableDebugLog) {
        print('[RouteRecorder] Error extracting page name: $e');
      }
      return '';
    }
  }

  /// 尝试提取页面Widget信息（调试模式专用）
  String _tryExtractPageWidget(Route<dynamic> route) {
    try {
      // 这个方法主要用于调试，尝试从路由的内部结构获取页面信息
      if (route is PageRoute) {
        // 尝试通过路由的hashCode生成唯一标识
        final hashId = route.hashCode.abs() % 10000;
        return 'Page_$hashId';
      }
      return '';
    } catch (e) {
      return '';
    }
  }

  /// 构建进入参数
  Map<String, dynamic>? _buildEnterParameters(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final parameters = <String, dynamic>{};
    
    // 记录来源路由
    if (previousRoute != null) {
      parameters['from'] = _getRouteName(previousRoute);
    } else {
      parameters['from'] = 'initial';
    }
    
    // 记录路由参数
    if (route.settings.arguments != null) {
      parameters['arguments'] = route.settings.arguments.toString();
    }
    
    // 记录是否是初始路由
    parameters['isInitialRoute'] = previousRoute == null;
    
    return parameters.isNotEmpty ? parameters : null;
  }

  /// 构建退出参数
  Map<String, dynamic>? _buildExitParameters(Route<dynamic> route, Route<dynamic>? targetRoute) {
    final parameters = <String, dynamic>{};
    
    // 记录目标路由
    if (targetRoute != null) {
      parameters['to'] = _getRouteName(targetRoute);
    } else {
      parameters['to'] = 'previous';
    }
    
    // 记录路由参数
    if (route.settings.arguments != null) {
      parameters['arguments'] = route.settings.arguments.toString();
    }
    
    return parameters.isNotEmpty ? parameters : null;
  }

  /// 构建替换参数
  Map<String, dynamic>? _buildReplaceParameters(Route<dynamic> newRoute, Route<dynamic>? oldRoute) {
    final parameters = <String, dynamic>{};
    
    // 记录被替换的路由
    if (oldRoute != null) {
      parameters['replacedFrom'] = _getRouteName(oldRoute);
    } else {
      parameters['replacedFrom'] = 'unknown';
    }
    
    // 记录新路由参数
    if (newRoute.settings.arguments != null) {
      parameters['arguments'] = newRoute.settings.arguments.toString();
    }
    
    return parameters.isNotEmpty ? parameters : null;
  }

  /// 调试日志
  void _debugLog(String action, String routeName, String? relatedRoute) {
    final relatedInfo = relatedRoute != null ? ' (related: $relatedRoute)' : '';
    print('[RouteRecorder] $action: $routeName$relatedInfo');
  }
}

/// 路由记录器观察器工厂
/// 提供便捷的创建方法
class RouteRecorderObserverFactory {
  
  /// 创建默认的路由观察器
  static FlutterRouteRecorderObserver createDefault() {
    return FlutterRouteRecorderObserver();
  }
  
  /// 创建带调试日志的路由观察器
  static FlutterRouteRecorderObserver createWithDebug() {
    return FlutterRouteRecorderObserver(
      enableDebugLog: true,
      recordParameters: true,
    );
  }
  
  /// 创建简化版路由观察器（不记录参数）
  static FlutterRouteRecorderObserver createSimple() {
    return FlutterRouteRecorderObserver(
      enableDebugLog: false,
      recordParameters: false,
    );
  }
  
  /// 创建自定义配置的路由观察器
  static FlutterRouteRecorderObserver createCustom({
    bool enableDebugLog = false,
    bool recordParameters = true,
  }) {
    return FlutterRouteRecorderObserver(
      enableDebugLog: enableDebugLog,
      recordParameters: recordParameters,
    );
  }
}

/// 路由记录器助手类
/// 提供便捷的集成方法
class RouteRecorderHelper {
  
  /// 初始化路由记录器系统
  /// [enableDebugLog] 是否启用调试日志
  /// [recordParameters] 是否记录参数信息
  /// [addListener] 是否添加默认监听器
  static FlutterRouteRecorderObserver initialize({
    bool enableDebugLog = false,
    bool recordParameters = true,
    bool addListener = true,
  }) {
    // 启动路由记录器引擎
    FlutterRouteRecorderEngine.instance.start();
    
    // 添加默认监听器（可选）
    if (addListener) {
      FlutterRouteRecorderEngine.instance.addListener((record, history) {
        if (enableDebugLog) {
          print('[RouteRecorder] ${record.actionType.name.toUpperCase()}: ${record.routeName}');
          print('[RouteRecorder] Active routes: ${FlutterRouteRecorderEngine.instance.getActiveRoutes().join(', ')}');
        }
      });
    }
    
    // 创建并返回观察器
    return RouteRecorderObserverFactory.createCustom(
      enableDebugLog: enableDebugLog,
      recordParameters: recordParameters,
    );
  }
  
  /// 快速设置MaterialApp的路由观察器
  /// 在MaterialApp中使用：navigatorObservers: RouteRecorderHelper.getNavigatorObservers()
  static List<NavigatorObserver> getNavigatorObservers({
    bool enableDebugLog = false,
    bool recordParameters = true,
  }) {
    return [
      initialize(
        enableDebugLog: enableDebugLog,
        recordParameters: recordParameters,
      ),
    ];
  }
  
  /// 停止路由记录器系统
  static void shutdown() {
    FlutterRouteRecorderEngine.instance.stop();
  }
  
  /// 获取当前路由统计信息的格式化字符串
  static String getFormattedStatistics() {
    final stats = FlutterRouteRecorderEngine.instance.getStatistics();
    final buffer = StringBuffer();
    
    buffer.writeln('=== Route Statistics ===');
    buffer.writeln('Total Records: ${stats['totalRecords']}');
    buffer.writeln('Unique Routes: ${stats['uniqueRoutes']}');
    buffer.writeln('Active Routes: ${(stats['activeRoutes'] as List).join(', ')}');
    buffer.writeln('Actions - Enter: ${stats['actionCount']['enter'] ?? 0}, Exit: ${stats['actionCount']['exit'] ?? 0}, Replace: ${stats['actionCount']['replace'] ?? 0}');
    buffer.writeln('Capacity: ${stats['totalRecords']}/${stats['maxCapacity']}');
    
    return buffer.toString();
  }
}