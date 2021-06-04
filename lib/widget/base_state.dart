///
/// Author: liyanjun43@jd.com
/// Date: 2020-11-30 10:23:00
/// FilePath: /mrd_flutter_framworks/lib/widget/base_state.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

abstract class BaseState<T extends StatefulWidget> extends State<T> {
  @override
  void dispose() {
    super.dispose();
    String runtimeType = widget.runtimeType.toString();
    logD("退出 $runtimeType", needCallInfo: false);
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
    String runtimeType = widget.runtimeType.toString();
    logD("进入 $runtimeType", needCallInfo: false);
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  @override
  void setState(f) {
    if (!mounted) return;
    super.setState(() {
      if (f != null) f();
    });
  }
}

abstract class BaseStateWithLifecycle<T extends StatefulWidget> extends StateWithLifecycle<T> {
  @override
  void dispose() {
    super.dispose();
    String runtimeType = widget.runtimeType.toString();
    logD("退出 $runtimeType", needCallInfo: false);
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
    String runtimeType = widget.runtimeType.toString();
    logD("进入 $runtimeType", needCallInfo: false);
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }

  @override
  void setState(f) {
    if (!mounted) return;
    super.setState(() {
      if (f != null) f();
    });
  }
}
