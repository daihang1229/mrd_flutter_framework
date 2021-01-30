part of jd.mrd_flutter_frameworks;

class LoadingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20.0.w),
          color: Colors.white,
          child: Center(
            child: Stack(alignment: AlignmentDirectional.center, children: <Widget>[
              cupertino.CupertinoActivityIndicator(
                radius: 20.0,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
