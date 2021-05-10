///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-10 19:56:48
/// FilePath: /mrd_flutter_framworks/lib/base/uitls/loading_uitl.dart
/// Description: 
///
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:bot_toast/bot_toast.dart';

dismissLoadingDialog({BuildContext context}){
 BotToast.closeAllLoading();
}

 showLoadingDialog({BuildContext context,String text = '加载中...', bool isCancel = false}) {
  BotToast.closeAllLoading();
  BotToast.showCustomLoading(
    backgroundColor:Color(0x01FFFFFF),
    toastBuilder: (c){
    return Center(
                  child: new Container(
                    width: 100.0,
                    height: 100.0,
                    padding: new EdgeInsets.all(8.0),
                    decoration: new BoxDecoration(
                      color: Color(0x83000000),
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                    child: new Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          child:CircularProgressIndicator(
                backgroundColor: Colors.redAccent[100],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.red[100]),
              ),
                        ),
                        new Container(height: 10.0),
                        new Container(
                            child: new Text(
                                text,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16))),
                      ],
                    ),
                  ),
                );
  });
 
}

