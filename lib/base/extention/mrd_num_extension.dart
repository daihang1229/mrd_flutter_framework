import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-04-25 10:53:09
/// FilePath: /jpat_flutter_framworks/lib/extention/jpat_num_extension.dart
/// Description: 
///


extension MrdNumUIExtension on num {
  
  /// 是否为空白字符串
  num get getNotNull {
    if(this == null) {
      return 0;
    }
    return this;
  } 

}
