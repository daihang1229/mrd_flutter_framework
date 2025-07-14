///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/map_utils.dart
/// Description: Map工具类，提供Map类型检查和处理功能
///
part of '../mrd_flutter_framworks.dart';

/// MapUtils - Map工具类
///
/// 提供Map类型的检查和处理功能，确保Map值的安全使用
/// 主要用于处理可能为null的Map值，避免空指针异常
///
/// 核心功能:
/// - 检查Map是否为null，为null时返回空Map
/// - 与扩展方法getNotNull配合使用，提供安全的Map处理
///
/// 使用场景:
/// - 处理网络请求返回的可能为null的Map数据
/// - 处理JSON解析结果
/// - 确保数据处理过程中不会因为null值导致异常
class MapUtils {
  /// 检查Map是否为null
  ///
  /// 如果传入的Map为null，则返回空Map
  /// 否则返回原Map
  ///
  /// 参数:
  /// - map: Map? 需要检查的Map
  ///
  /// 返回值:
  /// - Map 非null的Map，如果输入为null则返回空Map
  ///
  /// 使用示例:
  /// ```dart
  /// Map? userData;
  /// Map safeData = MapUtils.checkMapEmpty(userData); // 返回空Map {}
  /// ```
  static Map checkMapEmpty(Map? map) {
    return map.getNotNull;
  }
}
