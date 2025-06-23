part of jd.mrd_flutter_frameworks;

/// DoubleUtils - 浮点数处理工具类
///
/// 提供浮点数(double)类型的安全处理功能，主要用于防止空值引起的异常。
/// 该工具类通过扩展方法处理可能为null的浮点数，确保返回有效值。
///
/// 核心功能：
/// - 空值检查与默认值处理
/// - 浮点数安全获取
///
/// 使用示例：
/// ```dart
/// double? value;
/// double safeValue = DoubleUtils.checkDoubleEmpty(value); // 返回0.0或其他默认值
/// ```
class DoubleUtils {
  /// 检查浮点数是否为空，为空则返回默认值
  ///
  /// 使用扩展方法getNotNull处理可能为null的浮点数
  ///
  /// 参数:
  /// - num: double? 需要检查的浮点数，可能为null
  ///
  /// 返回值:
  /// - double 非空的浮点数，如果输入为null则返回默认值(通常为0.0)
  static double checkDoubleEmpty(double? num) {
    return num.getNotNull;
  }
}
