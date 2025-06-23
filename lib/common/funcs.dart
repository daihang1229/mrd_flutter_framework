///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/common/funcs.dart
/// Description: 通用函数和类型定义，提供常用的函数类型别名和实用工具函数
///
part of jd.mrd_flutter_frameworks;

/// 取消警告回调函数类型
///
/// 用于处理警告取消事件的回调函数
///
/// 参数:
/// - code: int 取消代码
typedef CancelWarnCallback = Function(int code);

/// 对话框列表项构建器函数类型
///
/// 用于构建对话框列表项的回调函数
///
/// 参数:
/// - data: T 列表项数据
///
/// 返回值:
/// - Widget 构建的列表项Widget
typedef DialogListItemBuilder<T> = Widget Function(T data);

/// 时间选择回调函数类型
///
/// 用于处理时间选择事件的回调函数
///
/// 参数:
/// - time: String 选择的时间字符串
typedef TimeSelectedCallback = Function(String time);

/// 提交成功回调函数类型
///
/// 用于处理提交成功事件的回调函数
typedef SubmitSuccessCallback = Function();

/// 对话框列表项选择回调函数类型
///
/// 用于处理对话框列表项选择事件的回调函数
///
/// 参数:
/// - data: T 选择的列表项数据
typedef DialogListSelectItemCallback<T> = Function(T data);

/// 响应JSON解析函数类型
///
/// 用于将JSON映射转换为指定类型对象的函数
///
/// 参数:
/// - body: Map<String, dynamic> JSON映射数据
///
/// 返回值:
/// - T 解析后的对象
typedef ResponseFromJson<T> = T Function(Map<String, dynamic> body);

/// 响应JSON序列化函数类型
///
/// 用于将指定类型对象转换为JSON映射的函数
///
/// 参数:
/// - body: T 要序列化的对象
///
/// 返回值:
/// - Map<dynamic, dynamic>? 序列化后的JSON映射
typedef ResponseToJson<T> = Map<dynamic, dynamic>? Function(T body);

/// 集合映射转换函数
///
/// 将一个集合中的每个元素通过回调函数转换为新类型，并返回转换后的列表
///
/// 参数:
/// - values: Iterable? 源集合
/// - callback: T Function(value) 转换回调函数
///
/// 返回值:
/// - List<T>? 转换后的列表，如果源集合为null则返回null
List<T>? codeIterable<T>(Iterable? values, T callback(value)) =>
    values?.map<T>(callback).toList();

/// 格式化数字为四位数字符串
///
/// 将数字格式化为四位数字符串，不足四位前面补0，保留符号
///
/// 参数:
/// - n: int 要格式化的数字
///
/// 返回值:
/// - String 格式化后的字符串
String fourDigits(int n) {
  int absN = n.abs();
  String sign = n < 0 ? "-" : "";
  if (absN >= 1000) return "$n";
  if (absN >= 100) return "${sign}0$absN";
  if (absN >= 10) return "${sign}00$absN";
  return "${sign}000$absN";
}

/// 格式化数字为两位数字符串
///
/// 将数字格式化为两位数字符串，不足两位前面补0
///
/// 参数:
/// - n: int 要格式化的数字
///
/// 返回值:
/// - String 格式化后的字符串
String twoDigits(int n) {
  if (n >= 10) return "$n";
  return "0$n";
}

/// 格式化日期时间
///
/// 将DateTime对象格式化为"YYYY-MM-DD HH:MM:SS"格式的字符串
///
/// 参数:
/// - time: DateTime 要格式化的日期时间
///
/// 返回值:
/// - String 格式化后的日期时间字符串
String formatDateTime(DateTime time) {
  return "${fourDigits(time.year)}-${twoDigits(time.month)}-${twoDigits(time.day)}"
      " ${twoDigits(time.hour)}:${twoDigits(time.minute)}:${twoDigits(time.second)}";
}

/// 将Map<dynamic, dynamic>转换为Map<String, dynamic>
///
/// 递归转换Map及其嵌套子Map，确保所有key都是String类型
/// 这在处理JSON数据或与需要String键的API交互时非常有用
///
/// 参数:
/// - map: Map<dynamic, dynamic>? 要转换的Map
///
/// 返回值:
/// - Map<String, dynamic>? 转换后的Map，如果输入为null则返回null
Map<String, dynamic>? convertToMapStringDynamic(Map<dynamic, dynamic>? map) {
  if (map == null) return null;
  final Map<String, dynamic> result = {};
  map.forEach((key, value) {
    if (key is String) {
      if (value is Map) {
        result[key] = convertToMapStringDynamic(value);
      } else if (value is List) {
        result[key] = value.map((item) {
          if (item is Map) {
            return convertToMapStringDynamic(item);
          } else {
            return item;
          }
        }).toList();
      } else {
        result[key] = value;
      }
    }
  });
  return result;
}
