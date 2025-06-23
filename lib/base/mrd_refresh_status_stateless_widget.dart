///
/// Author: liyanjun43@jd.com
/// Date: 2021-12-20 17:26:32
/// FilePath: /mrd_flutter_framworks/lib/base/mrd_refresh_status_stateless_widget.dart
/// Description: 提供带有刷新状态的无状态组件，用于展示不同加载状态的UI
///
import 'package:flutter/material.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:jpat_flutter_state_manage/src/config.dart';
import 'package:jpat_flutter_state_manage/src/const/jpat_constants.dart';
import 'package:jpat_flutter_state_manage/src/widget/jpat_base_empty_widget.dart';
import 'package:jpat_flutter_state_manage/src/widget/jpat_text_button.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

/// MrdRefreshStatusStatelessWidget - 京东物流移动研发部刷新状态无状态组件
///
/// 继承自JpatBaseRefreshStatusStatelessWidget，为应用提供统一的刷新状态UI组件
/// 根据不同的数据加载状态（加载中、空数据、错误、网络错误）展示对应的UI
///
/// 泛型参数:
/// - T: 状态模型类型，必须是JpatBaseStateModel的子类
///
/// 核心功能:
/// - 统一的加载中状态UI
/// - 统一的空数据状态UI
/// - 统一的错误状态UI
/// - 统一的网络错误状态UI
/// - 支持点击刷新操作
abstract class MrdRefreshStatusStatelessWidget<T extends JpatBaseStateModel>
    extends JpatBaseRefreshStatusStatelessWidget<T> {
  MrdRefreshStatusStatelessWidget({
    super.key,
    required model,
  }) : super(model: model);

  /// 创建加载中状态UI
  ///
  /// 在数据加载过程中显示的UI组件
  ///
  /// 返回值:
  /// - Widget 加载中状态UI组件
  @override
  Widget createLoadingWidget() {
    return Container(
        margin: loadingMargin,
        padding: loadingPadding,
        width: loadingWidgetWidth,
        height: loadingWidgetHeight,
        child: Center(
          child: Container(
            color: Colors.transparent,
            child: mrdDarkLoading,
          ),
        ));
  }

  /// 创建空数据状态UI
  ///
  /// 在数据为空时显示的UI组件，支持点击刷新
  ///
  /// 返回值:
  /// - Widget 空数据状态UI组件
  @override
  Widget createEmptyWidget() {
    return Container(
        margin: loadingMargin,
        padding: loadingPadding,
        child: JpatBaseErrorContentWidget(
          model.initLoadData,
          child: _errorWidget(
            icon: JpatConstant.frame_no_data_image_path,
            operateName: '点击刷新',
            package: Config.PACKAGE_MRD,
            errorMsg: model.errorMessage.getNotNull.isEmpty
                ? '暂无数据'
                : model.errorMessage,
          ),
        ));
  }

  /// 创建错误状态UI
  ///
  /// 在数据加载出错时显示的UI组件，支持点击刷新
  ///
  /// 返回值:
  /// - Widget 错误状态UI组件
  @override
  Widget createErrorWidget() {
    return Container(
        margin: loadingMargin,
        padding: loadingPadding,
        child: JpatBaseErrorContentWidget(
          model.initLoadData,
          child: _errorWidget(
            icon: JpatConstant.frame_wrong_data_image_path,
            operateName: '点击刷新',
            package: Config.PACKAGE_MRD,
            errorMsg: model.errorMessage,
          ),
        ));
  }

  /// 创建网络错误状态UI
  ///
  /// 在网络连接错误时显示的UI组件，支持点击刷新
  ///
  /// 返回值:
  /// - Widget 网络错误状态UI组件
  @override
  Widget createErrorNoNetWidget() {
    return Builder(builder: (context) {
      return Container(
          margin: loadingMargin,
          padding: loadingPadding,
          child: JpatBaseErrorContentWidget(
            model.initLoadData,
            child: _errorWidget(
              icon: JpatConstant.frame_net_error_image_path,
              operateName: '点击刷新',
              package: Config.PACKAGE_MRD,
              errorMsg: model.errorMessage,
            ),
          ));
    });
  }

  /// 创建通用错误组件
  ///
  /// 内部方法，用于创建统一风格的错误UI组件
  ///
  /// 参数:
  /// - icon: String 错误图标资源路径
  /// - operateName: String 操作按钮文本
  /// - package: String 资源包名
  /// - errorMsg: String? 错误信息文本
  ///
  /// 返回值:
  /// - Widget 错误UI组件
  Widget _errorWidget({
    required String icon,
    required String operateName,
    required String package,
    required String? errorMsg,
  }) {
    return MrdRefreshErrorWidget(
      icon: icon,
      package: package,
      operateName: operateName,
      errorMsg: errorMsg,
      errorWidgetHeight: errorWidgetHeight,
      errorWidgetWidth: errorWidgetWidth,
      onOperateTap: model.initLoadData,
      needErrorImage: true,
    );
  }
}

/// MrdRefreshErrorWidget - 刷新错误组件
///
/// 用于显示各种错误状态的UI组件，包含图标、错误信息和操作按钮
///
/// 核心功能:
/// - 可配置的错误图标
/// - 可配置的错误信息
/// - 可配置的操作按钮
/// - 支持点击刷新操作
class MrdRefreshErrorWidget extends StatelessWidget {
  /// 错误图标资源路径
  final String? icon;

  /// 操作按钮文本
  final String operateName;

  /// 资源包名
  final String? package;

  /// 错误组件宽度
  final double errorWidgetWidth;

  /// 错误组件高度
  final double errorWidgetHeight;

  /// 是否需要显示错误图片
  final bool needErrorImage;

  /// 错误信息文本
  final String? errorMsg;

  /// 操作按钮点击回调
  final GestureTapCallback? onOperateTap;

  /// 构造函数
  ///
  /// 参数:
  /// - key: Key? 组件键
  /// - icon: String? 错误图标资源路径
  /// - package: String? 资源包名
  /// - operateName: String 操作按钮文本
  /// - errorWidgetHeight: double 错误组件高度
  /// - errorWidgetWidth: double 错误组件宽度
  /// - needErrorImage: bool 是否需要显示错误图片，默认为true
  /// - errorMsg: String? 错误信息文本
  /// - onOperateTap: GestureTapCallback? 操作按钮点击回调
  const MrdRefreshErrorWidget({
    super.key,
    required this.icon,
    required this.package,
    required this.operateName,
    required this.errorWidgetHeight,
    required this.errorWidgetWidth,
    this.needErrorImage = true,
    this.errorMsg,
    this.onOperateTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: errorWidgetWidth,
      height: errorWidgetHeight,
      color: Colors.white,
      alignment: Alignment.center,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            Widget widget = Container();
            switch (index) {
              case 0:
                needErrorImage
                    ? Container()
                    : SizedBox(
                        width: errorWidgetWidth,
                        child: Image.asset(
                          icon!,
                          package: package,
                        ),
                      );
                break;
              case 1:
                widget = errorMsg.getNotNull.isEmpty
                    ? Container()
                    : Container(
                        width: errorWidgetWidth,
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        alignment: Alignment.topCenter,
                        child: Text(errorMsg.getNotNull,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black45,
                            )),
                      );
                break;
              case 2:
                Container(
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(bottom: 2.0),
                  child: JPatTextButton(
                    operateName,
                    onTapHandler: onOperateTap,
                  ),
                );
                break;
            }
            return widget;
          }),
    );
  }
}
