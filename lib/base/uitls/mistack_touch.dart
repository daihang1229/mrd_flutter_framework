///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 16:59:51
/// FilePath: /mrd_flutter_framworks/lib/base/uitls/mistack_touch.dart
/// Description: 
///
///触摸屏蔽
class MistakeTouch{
  ///上次时间
  // int lastTime = 0;
  ///上次时间表
  Map<String,int> lastTimeMap = {};
  ///屏蔽时间
  final int periodMilliseconds;
  MistakeTouch({this.periodMilliseconds = 350});

  ///是否可以继续执行
  bool canPass(String key){
    ///防止界面显示不正确，加入防误触
    var curTime = DateTime.now().millisecondsSinceEpoch;
    if(curTime - (lastTimeMap[key]??0) < periodMilliseconds){
      return false;
    }
    lastTimeMap[key] = curTime;///当前点击就是上一次点击不记录时间
    return true;
  }
}