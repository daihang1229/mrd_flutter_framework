///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-18 18:30:49
/// FilePath: /mrd_flutter_framworks/lib/widget/text_button.dart
/// Description:
///
///
/// Author: liyanjun43@jd.com
/// Date: 2019-12-20 09:49:52
/// FilePath: /mrd_flutter_framworks/lib/widget/text_button.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

typedef void OnTapHandler();

class MRDTextButton extends StatefulWidget {
  final String textContent;
  final OnTapHandler? onTapHandler;

  MRDTextButton({this.textContent = '', this.onTapHandler, Key? key}) : super(key: key);

  @override
  MRDTextButtonState createState() => MRDTextButtonState();
}

class MRDTextButtonState extends State<MRDTextButton> {
  void _handleTap() {
    if (widget.onTapHandler != null) widget.onTapHandler!();
  }

  Widget build(BuildContext context) {
    return new GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _handleTap,
        child: new Container(
          child: new Center(
              child: new Text(
                widget.textContent,
                style: new TextStyle(fontSize: FontSize.font_sp14, color: Colours.text_white),
              )),
          width: 100.0.w,
          height: 30.0.w,
          margin: EdgeInsets.only(bottom: 1.0.w),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: const LinearGradient(colors: [Colours.bg_ffe34d44, Colours.bg_ffff643f]),
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        ));
  }
}
