part of jd.mrd_flutter_frameworks;


class LoadingTranslucenceWidget extends StatelessWidget{

  Widget content;

  LoadingTranslucenceWidget(this.content);

  @override
  Widget build(BuildContext context) {
    Widget loading = new Container(
      padding: new EdgeInsets.all(20.0.w),
      color: Colours.bg_33000000,
      child: new Center(
          child: new Stack(
              alignment: AlignmentDirectional.center,
              children: <Widget>[
                new cupertino.CupertinoActivityIndicator(
                  radius: 20.0,
                ),
              ]
          ),
      ),
    );

    return new Scaffold(
      body: new Stack(
        children: <Widget>[
          content,
          loading,
        ],
      ),
    );
  }
}
