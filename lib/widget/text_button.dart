/*
 * @Author: songhongshuai songhongshuai@jd.com
 * @Date: 2024-04-10 16:08:47
 * @LastEditors: songhongshuai songhongshuai@jd.com
 * @LastEditTime: 2024-04-11 14:34:41
 * @FilePath: /mrd_flutter_framworks/lib/widget/text_button.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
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

typedef OnTapHandler = void Function();

class MRDTextButton extends StatefulWidget {
  final String textContent;
  final OnTapHandler? onTapHandler;

  const MRDTextButton({this.textContent = '', this.onTapHandler, Key? key})
      : super(key: key);

  @override
  MRDTextButtonState createState() => MRDTextButtonState();
}

class MRDTextButtonState extends State<MRDTextButton> {
  void _handleTap() {
    if (widget.onTapHandler != null) widget.onTapHandler!();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _handleTap,
        child: Container(
          child: Center(
              child: Text(
            widget.textContent,
            style: TextStyle(
                fontSize: FontSize.font_sp14, color: Colours.text_white),
          )),
          width: 160.0.w,
          height: 40.0.w,
          margin: EdgeInsets.only(bottom: 1.0.w),
          decoration: const BoxDecoration(
            shape: BoxShape.rectangle,
            gradient: LinearGradient(
                colors: [Colours.bg_ffe34d44, Colours.bg_ffff643f]),
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        ));
  }
}
