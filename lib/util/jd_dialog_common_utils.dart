
part of jd.mrd_flutter_frameworks;



class JDDialogCommonUtils {
  static void showCommontDialog(BuildContext context, String content,
      {String title,
        String btn1String = "取消",
        String btn2String = "确定",
        Function btn1Event,
        Function btn2Event,
        bool showBtn2 = true}) {
    showDialog(
        context: context,
        builder: (context) {
          return new JDCupertinoAlertDialog(
            title: ObjectUtil.isEmpty(title) ? Container():new Text(title),
            content: new Text(content),
            actions: <Widget>[
              new CupertinoDialogAction(
                child: new Text(btn1String,style: TextStyle(color: Colours.text_ffff483d,fontWeight: FontWeight.normal),),
                isDefaultAction: true,
                onPressed: () {
                  if (btn1Event != null) {
                    btn1Event();
                  }
                },
              ),
              showBtn2
                  ? new CupertinoDialogAction(
                child: new Text(btn2String,style: TextStyle(color: Colours.text_ffff483d,fontWeight: FontWeight.bold)),
                isDestructiveAction: true,
                onPressed: () {
                  if (btn2Event != null) {
                    btn2Event();
                  }
                },
              )
                  : Container(),
            ],
          );
        });
  }
}
