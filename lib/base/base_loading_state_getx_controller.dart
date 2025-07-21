/// Author: zhuxiaoan1
/// Date: 2025-06-24
/// Description: 基于GetX的加载状态控制器，提供统一的加载状态管理机制
/// 
/// 示例:
/// ```dart
/// class MyController extends BaseLoadingStateGetXController {
///   Future<void> fetchData() async {
///     standardizedProcess(() {
///       // 执行网络请求或其他操作
///       return fetchResult();
///     });
///   }
/// }
///
/// // or
///
/// class MyController extends BaseLoadingStateGetXController {
///   fetchData() async {
///     moveToLoading();
///     final result = await net();
///     if (result.成功) {
///        moveToSuccess();
///     } else {
///       moveToError(result.error);
///     }
///   }
/// }
///
/// // 在UI中使用
/// Obx(() => controller.loadingState.value.whenComplete((state) {
///   if (state.isSuccess()) {
///     return SuccessWidget();
///   } else {
///     return ErrorWidget(state as Error);
///   }
/// }));
///
/// // or
///
///     ever(_model.loadingState, (callback) {
///       callback.whenLoading((state) {
///       });
///
///       callback.whenError((state) {
///       });
///
///       callback.whenSuccess((state) {
///       });
///
///       callback.whenComplete((state) {
///       });
///     });
///
/// ```

import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_network/flutter_network.dart';

/// vm 的基层, 包含了状态态的设置
/// 基于GetX的加载状态控制器基类
/// 提供加载状态管理和状态转换的基础功能
/// 继承此类可以轻松实现加载状态的管理和UI更新
abstract class BaseLoadingStateGetXController extends GetxController {
  /// 加载状态，使用Rx包装以实现响应式更新
  final Rx<BaseLoadingState> loadingState = Rx<BaseLoadingState>(BaseLoadingState.LoadingNone);

  /// 将状态更新为加载中
  /// [sign] 标识符，用于区分不同的加载操作
  /// [any] 可携带的任意数据
  void moveToLoading({int sign = 0, dynamic any}) {
    // 更新状态为加载中，并传递标识符和附加数据
    loadingState.value = BaseLoadingState.loading(sign, any);
  }

  /// 将状态更新为加载失败
  /// [ex] 异常对象，包含错误信息
  /// [sign] 标识符，用于区分不同的加载操作
  /// [any] 可携带的任意数据
  void moveToError(BaseLoadingException ex, {int sign = 0, dynamic any}) {
    // 更新状态为加载失败，并传递异常信息、标识符和附加数据
    loadingState.value = BaseLoadingState.error(ex, sign, any);
  }

  /// 将状态更新为加载成功
  /// [sign] 标识符，用于区分不同的加载操作
  /// [any] 可携带的任意数据，通常是加载成功的结果
  void moveToSuccess({int sign = 0, dynamic any}) {
    // 更新状态为加载成功，并传递标识符和附加数据
    loadingState.value = BaseLoadingState.success(sign, any);
  }


  /// 将状态更新为空状态
  /// [sign] 标识符，用于区分不同的加载操作
  /// [any] 可携带的任意数据，通常是加载成功的结果
  void moveToEmpty({int sign = 0, dynamic any}) {
    // 更新状态为加载成功，并传递标识符和附加数据
    loadingState.value = BaseLoadingState.empty(sign, any);
  }

  /// 标准化的加载流程执行方法
  /// 自动处理加载状态的转换和异常捕获
  /// [run] 需要执行的操作函数
  /// [sign] 标识符，用于区分不同的加载操作
  /// [loadingAny] 加载中状态可携带的数据
  /// [errorAny] 错误状态可携带的数据
  void standardizedProcess<T>(T? Function() run,
      {int sign = 0, dynamic loadingAny, dynamic errorAny}) {
    try {
      // 首先将状态设置为加载中
      moveToLoading(sign: sign, any: loadingAny);
      // 执行传入的操作函数
      final t = run.call();
      // 操作成功完成后，将状态设置为成功，并传递操作结果
      moveToSuccess(sign: sign, any: t);
    } catch (e) {
      // 捕获异常并处理
      if (e is BaseLoadingException) {
        // 如果是已知的BaseException类型异常，直接使用
        moveToError(e, sign: sign, any: errorAny);
        return;
      }
      // 其他类型的异常，包装为ErrorException
      moveToError(ErrorLoadingException(e.toString()), sign: sign);
    }
  }
}

/// 加载状态的密封类
/// 使用sealed class确保所有可能的状态都被处理
sealed class BaseLoadingState {
  /// 标识符，用于区分不同的加载操作
  final int sign;
  
  /// 可携带的任意数据，根据不同状态可能有不同含义
  final dynamic any;

  /// 构造函数
  /// [sign] 标识符
  /// [any] 可选的附加数据
  const BaseLoadingState(this.sign, [this.any]);

  /// 无状态常量，表示初始状态
  static const LoadingNone = _LoadingNone();

  /// 创建加载中状态的工厂方法
  /// [sign] 标识符
  /// [any] 可选的附加数据
  factory BaseLoadingState.loading(int sign, [dynamic any]) = Loading;

  /// 创建加载失败状态的工厂方法
  /// [ex] 异常对象
  /// [sign] 标识符
  /// [any] 可选的附加数据
  factory BaseLoadingState.error(BaseLoadingException ex, int sign, [dynamic any]) = LoadingError;

  /// 创建加载成功状态的工厂方法
  /// [sign] 标识符
  /// [any] 可选的附加数据，通常是加载成功的结果
  factory BaseLoadingState.success(int sign, [dynamic any]) = LoadingSuccess;

  /// 创建加载成功状态的工厂方法,但是数据为空
  /// [sign] 标识符
  /// [any] 可选的附加数据，通常是加载成功的结果
  factory BaseLoadingState.empty(int sign, [dynamic any]) = LoadingEmpty;
}

/// 无状态类，表示初始或未开始加载的状态
class _LoadingNone extends BaseLoadingState {
  /// 构造函数，使用最小整数值作为标识符
  const _LoadingNone() : super(-9223372036854775808);
}

/// 加载中状态类
class Loading extends BaseLoadingState {
  /// 构造函数
  /// [sign] 标识符
  /// [any] 可选的附加数据
  Loading(int sign, [dynamic any]) : super(sign, any);
}

/// 加载失败状态类
class LoadingError extends BaseLoadingState {
  /// 异常对象，包含错误信息
  final BaseLoadingException ex;

  /// 构造函数
  /// [ex] 异常对象
  /// [sign] 标识符
  /// [any] 可选的附加数据
  LoadingError(this.ex, int sign, [dynamic any]) : super(sign, any);
}


/// 请求到数据，但是数据空状态类
class LoadingEmpty extends BaseLoadingState {

  /// 构造函数
  /// [sign] 标识符
  /// [any] 可选的附加数据
  LoadingEmpty(int sign, [dynamic any]) : super(sign, any);
}

/// 加载成功状态类
class LoadingSuccess extends BaseLoadingState {
  /// 构造函数
  /// [sign] 标识符
  /// [any] 可选的附加数据，通常是加载成功的结果
  LoadingSuccess(int sign, [dynamic any]) : super(sign, any);
}

/// 异常基类，所有自定义异常的父类
abstract class BaseLoadingException implements Exception {
  /// 异常消息
  final String message;

  /// 构造函数
  /// [message] 异常消息
  BaseLoadingException(this.message);
}

/// 错误异常类，通常用于表示网络请求或其他操作中的错误
class ErrorLoadingException extends BaseLoadingException {
  /// 可选的Dio响应对象，包含HTTP响应信息
  final dio.Response? response;

  /// 构造函数
  /// [message] 异常消息
  /// [response] 可选的Dio响应对象
  ErrorLoadingException(String message, {this.response}) : super(message);
}

/// 失败异常类，通常用于表示业务逻辑层面的失败
class FailureLoadingException extends BaseLoadingException {
  /// 可选的基础响应对象，包含业务响应信息
  final BaseResponse? baseResponse;

  /// 构造函数
  /// [baseResponse] 可选的基础响应对象
  /// 如果baseResponse为空，则使用默认错误消息
  FailureLoadingException({this.baseResponse})
      : super(baseResponse?.getResponseMessage() ?? '网络异常, 请稍后重试');
}

/// 加载状态的扩展方法
/// 提供便捷的状态判断和回调处理
extension LoadingStateExt on BaseLoadingState {
  /// 当状态为加载中时执行回调
  /// [run] 需要执行的回调函数，接收Loading状态对象
  void whenLoading(Function(Loading state) run) {
    // 检查当前是否为加载中状态
    if (!isLoading()) {
      return;
    }
    // 执行回调，传入当前状态
    run(this as Loading);
  }

  /// 当状态为加载成功时执行回调
  /// [run] 需要执行的回调函数，接收Success状态对象
  void whenSuccess(Function(LoadingSuccess state) run) {
    // 检查当前是否为加载成功状态
    if (!isSuccess()) {
      return;
    }
    // 执行回调，传入当前状态
    run(this as LoadingSuccess);
  }

  /// 当状态为加载失败时执行回调
  /// [run] 需要执行的回调函数，接收Error状态对象
  void whenError(Function(LoadingError state) run) {
    // 检查当前是否为加载失败状态
    if (!isError()) {
      return;
    }
    // 执行回调，传入当前状态
    run(this as LoadingError);
  }

  /// 当加载完成（成功或失败）时执行回调
  /// [run] 需要执行的回调函数，接收LoadingState状态对象
  void whenComplete(Function(BaseLoadingState state) run) {
    // 检查当前是否为完成状态（成功或失败）
    if (!isComplete()) {
      return;
    }
    // 执行回调，传入当前状态
    run(this);
  }


  /// 当加载为空 时执行回调
  /// [run] 需要执行的回调函数，接收LoadingState状态对象
  void whenEmpty(Function(BaseLoadingState state) run) {
    // 检查当前是否为完成状态（成功或失败）
    if (!isEmpty()) {
      return;
    }
    // 执行回调，传入当前状态
    run(this as LoadingEmpty);
  }

  /// 判断当前是否为空状态
  /// 返回布尔值，true表示当前是空状态
  bool isEmpty() {
    // 通过类型检查判断是否为Loading类型
    return this is LoadingEmpty;
  }
  /// 判断当前是否为加载中状态
  /// 返回布尔值，true表示当前是加载中状态
  bool isLoading() {
    // 通过类型检查判断是否为Loading类型
    return this is Loading;
  }

  /// 判断当前是否为加载成功状态
  /// 返回布尔值，true表示当前是加载成功状态
  bool isSuccess() {
    // 通过类型检查判断是否为Success类型
    return this is LoadingSuccess;
  }

  /// 判断当前是否为加载失败状态
  /// 返回布尔值，true表示当前是加载失败状态
  bool isError() {
    // 通过类型检查判断是否为Error类型
    return this is LoadingError;
  }

  /// 判断当前是否为加载完成状态（成功或失败）
  /// 返回布尔值，true表示当前是加载完成状态
  bool isComplete() {
    // 通过检查是否为成功或失败状态来判断是否完成
    return isSuccess() || isError();
  }
}
