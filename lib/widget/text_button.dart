part of jd.mrd_flutter_frameworks;


typedef void OnTapHandler();

class TextButton extends StatefulWidget {

  final String textContent;
  final OnTapHandler onTapHandler;

  TextButton({this.textContent,this.onTapHandler,Key key}) : super(key: key);

  @override
  _TextButton createState() => new _TextButton(textContent,onTapHandler: onTapHandler);

}

class _TextButton extends State<TextButton> {

  final String textContent;
  final OnTapHandler onTapHandler;
  _TextButton(this.textContent,{this.onTapHandler});

  bool _active = false;
  void _handleTap() {
    onTapHandler();
  }
  void _handleTapDown(TapDownDetails tabDownDetails) {
    setState(() {
      _active = true;
    });
  }
  void _handleTapUp(TapUpDetails tabUpDetails) {
    setState(() {
      _active = false;
    });
  }
  Widget build(BuildContext context) {

//    Color color = _active ? Colors.black : Colors.black54;

    return new GestureDetector(
      behavior: HitTestBehavior.opaque,
        onTap: _handleTap,
//        onTapDown: _handleTapDown,
//        onTapUp: _handleTapUp,
        child: new Container(
            child: new Center(
                child: new Text(
                  textContent,
                  style: new TextStyle(fontSize: 14.0, color: Colors.white),
                )
            ),
            width: 100.0,
            height: 30.0,
          margin: const EdgeInsets.only(bottom: 1.0),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: const LinearGradient(
                colors: [Color(0xFFE34D44), Color(0xFFFF643F)]),
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        )
    );
  }
}