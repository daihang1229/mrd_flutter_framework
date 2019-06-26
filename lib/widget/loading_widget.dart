part of jd.mrd_flutter_frameworks;


class LoadingWidget extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    Widget loading = new Container(
      padding: new EdgeInsets.all(20.0),
      color: Colors.white,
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
      body: new Center(
        child: loading,
      ),
    );
  }
}
