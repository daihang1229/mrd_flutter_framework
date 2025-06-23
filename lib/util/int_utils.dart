part of jd.mrd_flutter_frameworks;

/// IntUtils - 整型数据处理工具类
///
/// 提供整型(int)数据的安全处理功能，主要用于防止空值引起的异常。
/// 该工具类通过扩展方法处理可能为null的整型数据，确保返回有效值。
///
/// 核心功能：
/// - 空值检查与默认值处理
/// - 整型数据安全获取
///
/// 使用示例：
/// ```dart
/// int? value;
/// int safeValue = IntUtils.checkIntEmpty(value); // 返回0或其他默认值
/// ```
class IntUtils {
  /// 检查整型数据是否为空，为空则返回默认值
  ///
  /// 使用扩展方法getNotNull处理可能为null的整型数据
  ///
  /// 参数:
  /// - num: int? 需要检查的整型数据，可能为null
  ///
  /// 返回值:
  /// - int 非空的整型数据，如果输入为null则返回默认值(通常为0)
  static int checkIntEmpty(int? num) {
    return num.getNotNull;
  }
}
