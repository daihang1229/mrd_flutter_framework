part of jd.mrd_flutter_frameworks;


class ProgressView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return new Center(
      child: new SizedBox(
        width: 24.0.w,
        height: 24.0.w,
        child: new CircularProgressIndicator(
          strokeWidth: 2.0.w,
        ),
      ),
    );
  }
}
