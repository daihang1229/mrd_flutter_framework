import 'package:common_utils/common_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showDialog(BuildContext context, String content,
      {String title,
        String btn1String = "取消",
        String btn2String = "确定",
        Function btn1Event,
        Function btn2Event,
        bool showBtn2 = true}) {
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return new CupertinoAlertDialog(
            title: ObjectUtil.isEmpty(title) ? Container():new Text(title),
            content: new Text(content),
            actions: <Widget>[
              new CupertinoDialogAction(
                child: new Text(btn1String,style: TextStyle(color: Color(0xff646464)),),
                isDefaultAction: true,
                onPressed: () {
                  if (btn1Event != null) {
                    btn1Event();
                  }
                },
              ),
              showBtn2
                  ? new CupertinoDialogAction(
                child: new Text(btn2String,style: TextStyle(color: Color(0xffFF483D))),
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
