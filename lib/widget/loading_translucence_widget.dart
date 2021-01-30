part of jd.mrd_flutter_frameworks;

class LoadingTranslucenceWidget extends StatelessWidget {
  final Widget content;

  LoadingTranslucenceWidget(this.content);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          content,
          Container(
            padding: EdgeInsets.all(20.0.w),
            color: Colours.bg_33000000,
            child: Center(
              child: Stack(alignment: AlignmentDirectional.center, children: <Widget>[
                cupertino.CupertinoActivityIndicator(
                  radius: 20.0,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
