part of jd.mrd_flutter_frameworks;

class BaseStateFulWidget extends StatefulWidget {

  Widget child;

  BaseStateFulWidget(this.child);

  @override
  _BaseStateFulWidgetState createState() => new _BaseStateFulWidgetState();
}

class _BaseStateFulWidgetState extends State<BaseStateFulWidget> {
  SystemUiOverlayStyle _systemUiOverlayStyle;
  @override
  void initState() {
    super.initState();
    _systemUiOverlayStyle = new SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
    );
  }
  @override
  Widget build(BuildContext context) {
    return new AnnotatedRegion<SystemUiOverlayStyle>(
        child: widget.child,
        value: _systemUiOverlayStyle);
  }
}