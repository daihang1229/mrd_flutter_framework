///
/// Author: liyanjun43@jd.com
/// Date: 2021-12-20 17:26:32
/// FilePath: /mrd_flutter_framworks/lib/base/mrd_refresh_status_stateless_widget.dart
/// Description:
///
import 'package:flutter/material.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:jpat_flutter_state_manage/src/widget/jpat_base_empty_widget.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:provider/provider.dart';
import 'package:jpat_flutter_appbar/jpat_flutter_appbar.dart';
import 'package:jpat_flutter_state_manage/src/config.dart';
import 'package:jpat_flutter_state_manage/src/const/jpat_constants.dart';
import 'package:jpat_flutter_base_pkg/jpat_flutter_base_pkg.dart';
import 'package:jpat_flutter_state_manage/src/widget/jpat_text_button.dart';

/*
 * 局部控件状态
 */
abstract class MrdRefreshStatusStatelessWidget<T extends JpatBaseStateModel> extends JpatBaseRefreshStatusStatelessWidget<T> {
  MrdRefreshStatusStatelessWidget({
    Key? key,
    required model,
  }) : super(key: key, model: model);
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
            errorMsg: model.errorMessage.getNotNull.isEmpty ? '暂无数据' : model.errorMessage,
          ),
        ));
  }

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

class MrdRefreshErrorWidget extends StatelessWidget {
  final String? icon;
  final String operateName;
  final String? package;
  final double errorWidgetWidth;
  final double errorWidgetHeight;
  final bool needErrorImage;
  final String? errorMsg;
  final GestureTapCallback? onOperateTap;

  const MrdRefreshErrorWidget({
    Key? key,
    required this.icon,
    required this.package,
    required this.operateName,
    required this.errorWidgetHeight,
    required this.errorWidgetWidth,
    this.needErrorImage = true,
    this.errorMsg,
    this.onOperateTap,
  }) : super(key: key);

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
            Widget _widget = Container();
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
                _widget = errorMsg.getNotNull.isEmpty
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
                  child: JPatTextButton(
                    operateName,
                    onTapHandler: onOperateTap,
                  ),
                  padding: const EdgeInsets.only(bottom: 2.0),
                );
                break;
            }
            return _widget;
          }),
    );
  }
}
