///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 17:21:32
/// FilePath: /mrd_flutter_framworks/lib/base/style/style.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'dimens.dart';


class ComBoxStyle{

 

  static getBoxDecRoundShade({double circular,startColor = Colours.bg_ffff483d,endColor = Colours.bg_ffe34d44}){
    circular  ??= 25.0.w;
    return BoxDecoration(
        shape: BoxShape.rectangle,
        gradient:LinearGradient(colors:[startColor,endColor]),
        borderRadius:BorderRadius.all(Radius.circular(circular)));
  }

}


class LineComRes{

}

///文本样式
class ComTxt {
 
  ///14sp
  static Widget getTextContentCommon(String content,{color =  Colours.text_ff404040,maxLines = 1,fontWeight = FontWeight.normal,decoration = TextDecoration.none,double height,Key key}){
//    color = null ? IHealthColors.predefine_font_common : color ;
    return Text(content??"",maxLines:maxLines,overflow:TextOverflow.ellipsis,style: TextStyle(color: color,fontSize: 14.ssp,fontWeight:fontWeight,decoration: decoration,height: height),key: key,);
  }

}

