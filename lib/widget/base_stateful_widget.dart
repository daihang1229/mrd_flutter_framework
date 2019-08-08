part of jd.mrd_flutter_frameworks;

class BaseStateFulWidget extends StatefulWidget {

  Widget child;

  BaseStateFulWidget(this.child);

  @override
  _BaseStateFulWidgetState createState() => new _BaseStateFulWidgetState();
}

class _BaseStateFulWidgetState extends State<BaseStateFulWidget> {

  @override
  Widget build(BuildContext context) {
//    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    return new AnnotatedRegion<SystemUiOverlayStyle>(
        child: widget.child,
        value: SystemUiOverlayStyle.light);
  }
}