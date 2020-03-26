///
/// Author: liyanjun43@jd.com
/// Date: 2019-11-27 09:37:02
/// LastEditTime: 2020-03-26 10:27:29
/// FilePath: /mrd_flutter_framworks/lib/widget/loading_widget.dart
/// Description: 
///
part of jd.mrd_flutter_frameworks;


class LoadingWidget extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    Widget loading = new Container(
      padding: new EdgeInsets.all(20.0.w),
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
