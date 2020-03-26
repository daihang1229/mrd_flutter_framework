///
/// Author: liyanjun43@jd.com
/// Date: 2019-12-20 09:49:52
/// LastEditTime: 2020-03-26 10:12:30
/// FilePath: /mrd_flutter_framworks/lib/widget/text_button.dart
/// Description: 
///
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
                  style: new TextStyle(fontSize: FontSize.font_ssp14, color: Colours.text_white),
                )
            ),
            width: 100.0.w,
            height: 30.0.w,
          margin:  EdgeInsets.only(bottom: 1.0.w),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: const LinearGradient(
                colors: [Colours.bg_ffe34d44, Colours.bg_ffff643f]),
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        )
    );
  }
}