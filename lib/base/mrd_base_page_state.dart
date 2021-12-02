import 'package:flutter/material.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:provider/provider.dart';
import 'package:jpat_flutter_appbar/jpat_flutter_appbar.dart';
import 'package:jpat_flutter_state_manage/src/uitls/jpat_navigator_util.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:50:47
/// FilePath: /mrd_flutter_framworks/lib/base/mrd_base_page_state.dart
/// Description:集成的JpatBasePageState,实现埋点
///MrdBasePage

abstract class MrdBasePage extends JpatBasePage {
  const MrdBasePage({Key? key, params}) : super(key: key, params: params);
}

abstract class MrdBasePageState<W extends JpatBasePage, T extends JpatBaseStateModel> extends JpatBasePageState<W, T> {
  @override
  void initState() {
    super.initState();
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  @override
  void dispose() {
    CommonChannel.trackEndPage(this.runtimeType.toString());
    super.dispose();
  }

  @protected
  Widget createAppBar() {
    return JpatAppbarWidgets.jpatcreateCommonTitleCenterAppBar(
      getTitle(),
      fontSize: FontSize.font_ssp18,
      color: Colours.text_ff404040,
      bgColor: Colors.white,
      hasBackStr: true,
      onBack: () {
        JpatNavigatorUtil.pop(context);
      },
    );
  }

  @override
  Widget createLoadingWidget() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(bottom: 50),
            color: Colors.transparent,
            child: mrdDarkLoading,
          ),
        ),
      ],
    );
  }

  @override
  double get textScaleFactor => Provider.of<TextScaleProvider>(context).textScale;
}
