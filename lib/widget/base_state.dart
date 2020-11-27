part of jd.mrd_flutter_frameworks;

abstract class BaseState<T extends StatefulWidget> extends State<T> {
  @override
  void dispose() {
    super.dispose();
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }
}

abstract class BaseStateWithLifecycle<T extends StatefulWidget> extends StateWithLifecycle<T> {
  @override
  void dispose() {
    super.dispose();
    CommonChannel.trackEndPage(this.runtimeType.toString());
  }

  @override
  void initState() {
    super.initState();
    CommonChannel.trackBeginPage(this.runtimeType.toString());
  }
}
