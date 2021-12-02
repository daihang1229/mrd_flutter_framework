///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/loading_translucence_widget.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class LoadingTranslucenceWidget extends StatelessWidget {
  final Widget content;

  const LoadingTranslucenceWidget(this.content, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          content,
          Container(
            padding: EdgeInsets.all(20.0.w),
            color: Colours.bg_33000000,
            child: const Center(
              child: mrdLightLoading,
            ),
          ),
        ],
      ),
    );
  }
}
