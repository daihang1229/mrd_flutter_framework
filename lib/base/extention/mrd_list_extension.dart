import 'package:flutter/cupertino.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-14 10:38:58
/// FilePath: /mrd_flutter_framworks/lib/base/extention/mrd_list_extension.dart
/// Description:
///
extension MrdListExtension<T> on List<T> {
  /// 是否为空白字符串
  List<T> get getNotNull {
    if (this == null) {
      return [];
    }
    return this;
  }




  T getSafeIndex({@required int index,@required T defalutValue}){
    List temp =  this ??this.getNotNull;
    if (index >= 0 && index < temp.length) return temp[index];
    return defalutValue;
  }
}
