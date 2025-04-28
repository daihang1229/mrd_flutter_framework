import 'package:flutter/material.dart';
import 'package:jpat_flutter_appbar/jpat_flutter_appbar.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:provider/provider.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-06-02 17:50:47
/// FilePath: /mrd_flutter_framworks/lib/base/mrd_base_page_state.dart
/// Description:集成的JpatBasePageState,实现埋点
///MrdBasePage

abstract class MrdBasePage extends JpatBasePage {
  const MrdBasePage({super.key, super.params});
}

abstract class MrdBasePageState<W extends JpatBasePage, T extends JpatBaseStateModel> extends JpatBasePageState<W, T> {
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    NavigatorUtil.navigatorMap[widget.toString()] = true;
    CommonChannel.trackBeginPage(runtimeType.toString());
  }

  /// 安全地调用 setState
  void safeSetState(VoidCallback fn) {
    if (!_disposed && mounted) {
      setState(fn);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    NavigatorUtil.navigatorMap[widget.toString()] = false;
    CommonChannel.trackEndPage(runtimeType.toString());
    super.dispose();
  }

  @override
  Widget createAppBar() {
    return JpatAppbarWidgets.jpatcreateCommonTitleCenterAppBar(
      getTitle(),
      fontSize: FontSize.font_ssp18,
      color: Colours.textBlack2,
      bgColor: Colors.white,
      hasBackStr: false,
      onBack: () {
        NavigatorUtil.pop(context);
        // JpatNavigatorUtil.pop(context);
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
