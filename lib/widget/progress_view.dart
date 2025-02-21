///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 09:18:01
/// FilePath: /mrd_flutter_framworks/lib/widget/progress_view.dart
/// Description:
///
part of jd.mrd_flutter_frameworks;

class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 24.0.w,
        height: 24.0.w,
        child: CircularProgressIndicator(
          strokeWidth: 2.0.w,
        ),
      ),
    );
  }
}
