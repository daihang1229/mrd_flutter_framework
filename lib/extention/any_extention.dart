///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/extention/any_extention.dart
/// Description: 对象扩展工具，为所有对象提供实用的扩展方法
///
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:mrd_flutter_framworks/net/response_error.dart';

/// 函数类型定义，用于let方法
///
/// 接收一个动态类型参数的函数类型
typedef LetFunction = void Function(dynamic it);

/// NullSafe - 对象安全操作扩展
///
/// 为所有对象提供实用的扩展方法，包括作用域函数和异常处理
///
/// 核心功能:
/// - let方法：类似Kotlin中的let作用域函数
/// - 请求异常处理：简化网络请求异常的处理
///
/// 使用场景:
/// - 链式调用
/// - 网络请求异常统一处理
extension NullSafe on Object {
  /// let作用域函数
  ///
  /// 类似Kotlin中的let函数，在对象上执行指定的操作
  /// 可用于链式调用和作用域限定
  ///
  /// 参数:
  /// - function: LetFunction 要执行的函数，接收当前对象作为参数
  ///
  /// 使用示例:
  /// ```dart
  /// someObject.let((it) {
  ///   // 使用it引用someObject
  ///   print(it.toString());
  /// });
  /// ```
  void let(LetFunction function) {
    function(this);
  }

  /// 处理请求异常
  ///
  /// 统一处理网络请求异常，显示友好的错误提示
  /// 如果是ResponseError类型，则显示其错误信息
  /// 否则显示通用网络错误提示
  ///
  /// 使用示例:
  /// ```dart
  /// try {
  ///   await apiCall();
  /// } catch (e) {
  ///   e.handleRequestException();
  /// }
  /// ```
  void handleRequestException() {
    if (this is ResponseError) {
      JDLToast.showText((this as ResponseError).message);
    } else {
      JDLToast.showText('网络请求失败，请检查网络后重试');
    }
  }
}
