import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// 基于GetX的页面状态抽象基类，泛型T为页面Widget类型，VM为ViewModel类型。
///
/// 主要功能：
/// - 封装ViewModel的注册、查找与释放，简化页面与ViewModel的绑定逻辑；
/// - 提供统一的页面返回处理逻辑，兼容Flutter与原生；
/// - 自动埋点页面时长统计；
/// - 适配安全区域（继承自SafeState）。
///
/// 使用方式：
/// - 继承本类，在[initState]中调用[registerViewModel]或[registerViewModelWithTag]注册ViewModel；
/// - 通过[viewModel]属性访问已注册的ViewModel实例。
///
/// 示例：
/// ```dart
/// class _BatchPickUpPageState extends BaseStateGetX<BatchPickUpPage, BatchPickUpViewModel> {
///   @override
///   void initState() {
///     super.initState();
///     // 注册ViewModel
///     registerViewModel(() => BatchPickUpViewModel(transWorkCode: widget.transWorkCode));
///   }
/// }
/// ```
///
abstract class BaseStateGetX<T extends StatefulWidget, VM extends GetxController> extends SafeState<T> {
  /// ViewModel实例，由子类通过registerViewModel方法设置
  VM? _viewModel;

  /// 存储ViewModel的tag，用于在dispose时正确清理
  String? _viewModelTag;

  /// 获取ViewModel实例
  VM get viewModel {
    if (_viewModel == null) {
      throw StateError('ViewModel未注册，请在initState中调用registerViewModel方法');
    }
    return _viewModel!;
  }

  /// 检查ViewModel是否已注册
  bool get hasViewModel => _viewModel != null;

  /// 当前vm实例的hashCode
  int _currentVMHashCode = 0;

  /// 注册ViewModel（无构造参数）
  ///
  /// [creator] ViewModel创建函数
  void registerViewModel(VM Function() creator) {
    if (_viewModel != null) {
      debugPrint('BaseStateGetX: ViewModel已注册');
      return;
    }
    _viewModel = Get.put<VM>(creator());
    _currentVMHashCode = _viewModel.hashCode;
  }

  /// 注册ViewModel（带tag）
  ///
  /// [creator] ViewModel创建函数
  /// [tag] 标识符，用于区分同类型的不同实例
  void registerViewModelWithTag(
    VM Function() creator, {
    String? tag,
  }) {
    if (_viewModel != null) {
      debugPrint('BaseStateGetX: ViewModel已注册');
      return;
    }
    _viewModelTag = tag;
    _viewModel = Get.put<VM>(
      creator(),
      tag: tag,
    );
    _currentVMHashCode = _viewModel.hashCode;
  }

  /// 处理返回操作：
  /// 如果当前页面可以返回，则带参数返回上一级；
  /// 如果不能返回（已到根页面），则通知原生端返回。
  void getOnBack<P>({P? param}) async {
    // 获取当前页面的 Navigator 状态
    final navigatorState = Navigator.of(context);
    // 如果可以返回上一页
    if (navigatorState.canPop()) {
      // 返回上一页，并可携带参数 param
      navigatorState.pop<P>(param);
    } else {
      // 如果不能返回（已到根页面），调用原生通道处理返回
      CommonChannel.onBackPress();
    }
  }

  @override
  void initState() {
    super.initState();
    CommonChannel.trackBeginPage(runtimeType.toString());
  }

  @override
  void dispose() {
    // 自动清理ViewModel
    if (_viewModel != null) {
      try {
        final String? tag = _viewModelTag;
        if (Get.isRegistered<VM>(tag: tag)) {
          // Get维护的实例对象
          final getRealVMHashCode = Get.find<VM>(tag: tag).hashCode;
          debugPrint('BaseStateGetX(${widget.runtimeType}): getRealVMHashCode=$getRealVMHashCode , _currentVMHashCode=${_currentVMHashCode}');
          if (getRealVMHashCode == _currentVMHashCode) {
            debugPrint('BaseStateGetX(${widget.runtimeType}): 清理ViewModel(${_viewModel.runtimeType})');
            Get.delete<VM>(tag: tag);
          } else {
            debugPrint('BaseStateGetX(${widget.runtimeType}): hashCode inconsistency, cancel cleanup');
          }
        }
      } catch (e) {
        debugPrint('BaseStateGetX(${widget.runtimeType}): 清理ViewModel(${_viewModel.runtimeType})时发生异常: $e');
      }
    }
    CommonChannel.trackEndPage(runtimeType.toString());
    super.dispose();
  }
}
