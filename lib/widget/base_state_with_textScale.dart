part of jd.mrd_flutter_frameworks;

abstract class BaseStateWithTextScale<T extends StatefulWidget>
    extends BaseState<T> with AutomaticKeepAliveClientMixin {
  @protected
  Widget buildBodyWidget(BuildContext context);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer<TextScaleProvider>(builder: (context, appInfo, _) {
      return MediaQuery(
        data:
            MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(appInfo.textScale)),
        child: buildBodyWidget(context),
      );
    });
  }

  @override
  @protected
  bool get wantKeepAlive => true;
}

abstract class BaseStateWithLifecycleWithTextScale<T extends StatefulWidget>
    extends BaseStateWithLifecycle<T> with AutomaticKeepAliveClientMixin {
  @protected
  Widget buildBodyWidget(BuildContext context);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer<TextScaleProvider>(builder: (context, appInfo, _) {
      return MediaQuery(
        data:
            MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(appInfo.textScale)),
        child: buildBodyWidget(context),
      );
    });
  }

  @override
  @protected
  bool get wantKeepAlive => true;
}
