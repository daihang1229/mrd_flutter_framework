part of jd.mrd_flutter_frameworks;

/*
   全局通用appBar
 */
class JDAppBar{

  BuildContext context;
  String title = "";
  double elevation = 0.0;
  Color backgroundColor = Colors.white;
  List<Widget> actions = null;

  PreferredSizeWidget bottom;
  GestureTapCallback backOnTap;

  JDAppBar(this.context,{this.title,this.elevation = 0.0,this.backgroundColor = Colors.white,this.actions,this.bottom,this.backOnTap});

  PreferredSizeWidget getAppBar(){
    return new AppBar(
      leading: new GestureDetector(
        onTap: backOnTap == null ? () {
          Navigator.pop(context);
        } : backOnTap,
        child: new Center(
          child: new Container(
            width: 20.0,
            height: 20.0,
            child: new Image.asset(
              'assets/images/back_arrow.png',
            ),
          ),
        ),
      ),
      actions: actions,
      elevation: elevation,
      backgroundColor: backgroundColor,
      centerTitle: true,
      title: new Text(
        title,
        style: const TextStyle(
          fontSize: 18.0,
//          color: ColorCustom.color3,
        ),
      ),
      bottom: bottom,
    );
  }
}