import 'package:flutter/material.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-14 10:36:06
/// FilePath: /mrd_flutter_framworks/lib/base/extention/mrd_map_extension.dart
/// Description: 
///
extension MrdMapExtension on Map {
  
  /// 是否为空白字符串
  Map get getNotNull {
    if(this == null) {
      return {};
    }
    return this;
  } 

  dynamic getSafekey({@required Object key,@required dynamic defalutValue}){
    Map r = this??this.getNotNull;
    if(this.containsKey(key)) return r[key];
    return defalutValue;
  }

}