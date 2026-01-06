/// 路由操作类型枚举
enum RouteActionType {
  /// 进入页面
  enter,

  /// 退出页面
  exit,

  /// 替换页面
  replace,
}

/// 路由记录项
class RouteRecord {
  /// 路由名称
  final String routeName;

  /// 操作类型
  final RouteActionType actionType;

  RouteRecord({
    required this.routeName,
    required this.actionType,
  });

  /// 转换为JSON格式
  Map<String, dynamic> toJson() {
    return {
      'routeName': routeName,
      'actionType': actionType.name,
    };
  }

  /// 从JSON创建RouteRecord
  factory RouteRecord.fromJson(Map<String, dynamic> json) {
    return RouteRecord(
      routeName: json['routeName'],
      actionType: RouteActionType.values.firstWhere(
        (e) => e.name == json['actionType'],
        orElse: () => RouteActionType.enter,
      ),
    );
  }

  @override
  String toString() {
    final action = actionType == RouteActionType.enter
        ? '进入'
        : actionType == RouteActionType.exit
            ? '退出'
            : '替换';
    return '$action: $routeName';
  }
}
