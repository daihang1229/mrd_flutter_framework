///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-30 10:23:00
/// FilePath: /mrd_flutter_frameworks/lib/widget/base_state.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

abstract class BaseStateWithTextScale<T extends StatefulWidget> extends BaseState<T> with AutomaticKeepAliveClientMixin {
  /*
   * 字体像素比，默认1.0，可以在全局状态管理设置，实现大小字体的适配
   */
  @protected
  double get textScaleFactor => CommonChannel.textScale;

  @protected
  Widget buildBodyWidget(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: textScaleFactor),
      child: buildBodyWidget(context),
    );
  }

  @protected
  bool get wantKeepAlive => true;
}

abstract class BaseStateWithLifecycleWithTextScale<T extends StatefulWidget> extends BaseStateWithLifecycle<T> with AutomaticKeepAliveClientMixin {
  /*
   * 字体像素比，默认1.0，可以在全局状态管理设置，实现大小字体的适配
   */
  @protected
  double get textScaleFactor => CommonChannel.textScale;

  @protected
  Widget buildBodyWidget(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: textScaleFactor),
      child: buildBodyWidget(context),
    );
  }

  @protected
  bool get wantKeepAlive => true;
}
