part of jd.mrd_flutter_frameworks;

/// MapUtils - Map集合处理工具类
///
/// 提供Map集合的安全处理功能，主要用于防止空值引起的异常。
/// 该工具类通过扩展方法处理可能为null的Map对象，确保返回有效值。
///
/// 核心功能：
/// - Map空值检查与默认值处理
/// - Map安全获取
///
/// 使用示例：
/// ```dart
/// Map? userMap;
/// Map safeMap = MapUtils.checkMapEmpty(userMap); // 返回空Map而不是null
/// ```
class MapUtils {
  /// 检查Map是否为空，为空则返回默认值
  ///
  /// 使用扩展方法getNotNull处理可能为null的Map对象
  ///
  /// 参数:
  /// - map: Map? 需要检查的Map对象，可能为null
  ///
  /// 返回值:
  /// - Map 非空的Map对象，如果输入为null则返回空Map
  static Map checkMapEmpty(Map? map) {
    return map.getNotNull;
  }
}
