import 'package:flutter/cupertino.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-14 10:38:58
/// FilePath: /mrd_flutter_framworks/lib/base/extention/mrd_list_extension.dart
/// Description:
///
extension MrdListExtension on List {
  /// 是否为空白字符串
  List get getNotNull {
    if (this == null) {
      return [];
    }
    return this;
  }


  dynamic operator [](int index) {
    List temp =  this ??this.getNotNull;
    if (index >= 0 && index < temp.length) return temp.indexOf(index);
    return null;
  }


  dynamic getSafeIndex({@required int index,@required dynamic defalutValue}){
    return this[index]??defalutValue;
  }
}
