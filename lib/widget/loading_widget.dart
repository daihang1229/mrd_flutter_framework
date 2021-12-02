///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/loading_widget.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({cupertino.Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20.0.w),
          color: Colours.bg_fff9f9f9,
          child: const Center(
            child: mrdDarkLoading,
          ),
        ),
      ),
    );
  }
}
