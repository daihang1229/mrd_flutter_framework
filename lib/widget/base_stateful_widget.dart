part of jd.mrd_flutter_frameworks;

class BaseStateFulWidget extends StatefulWidget {
  Widget child;

  BaseStateFulWidget(this.child, {super.key});

  @override
  _BaseStateFulWidgetState createState() => _BaseStateFulWidgetState();
}

class _BaseStateFulWidgetState extends State<BaseStateFulWidget> {
  late SystemUiOverlayStyle _systemUiOverlayStyle;

  @override
  void initState() {
    super.initState();
    _systemUiOverlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(child: widget.child, value: _systemUiOverlayStyle);
  }
}
