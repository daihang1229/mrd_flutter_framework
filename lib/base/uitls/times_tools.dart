import 'date_utl.dart';

///
/// Date: 2020-10-31 22:51:08
/// FilePath: /sort/tools/times_tools.dart
/// Description: 测试时间的工具类
///


class TimesTools {
    static  final DateFormat _fmt = DateFormat.DEFAULT;
	
	
	 static void test(String title, Function task) {
		if (task == null) return;
		title = (title == null) ? "" : ("【" + title + "】");
		print(title);
    print("开始：${DateUtil.getDateStrByDateTime(DateTime.now(),format: _fmt)}");
		int begin =  DateUtil.getNowDateMs();
		task();
		int end =  DateUtil.getNowDateMs();
	  print("结束 ${DateUtil.getDateStrByDateTime(DateTime.now(),format: _fmt)}");
		double delta = (end - begin) / 1000.0;
	  print("耗时：$delta 秒");
		print("========================================================");
	}
}