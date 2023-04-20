import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

abstract class BaseStateWithTextScale<T extends StatefulWidget>
    extends BaseState<T> with AutomaticKeepAliveClientMixin {
  @protected
  Widget buildBodyWidget(BuildContext context);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return MediaQuery(
      data: MediaQuery.of(context),
      child: buildBodyWidget(context),
    );
  }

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
    return MediaQuery(
      data: MediaQuery.of(context),
      child: buildBodyWidget(context),
    );
  }

  @protected
  bool get wantKeepAlive => true;
}
