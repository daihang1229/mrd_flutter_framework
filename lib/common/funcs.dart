part of jd.mrd_flutter_frameworks;

typedef CancelWarnCallback = Function(int code);

typedef DialogListItemBuilder<T> = Widget Function(T data);

typedef TimeSelectedCallback = Function(String time);

typedef SubmitSuccessCallback = Function();

typedef DialogListSelectItemCallback<T> = Function(T data);

typedef ResponseFromJson<T> = T Function(Map<String, dynamic> body);

typedef ResponseToJson<T> = Map<dynamic, dynamic>? Function(T body);

List<T>? codeIterable<T>(Iterable? values, T callback(value)) =>
    values?.map<T>(callback).toList();

String fourDigits(int n) {
  int absN = n.abs();
  String sign = n < 0 ? "-" : "";
  if (absN >= 1000) return "$n";
  if (absN >= 100) return "${sign}0$absN";
  if (absN >= 10) return "${sign}00$absN";
  return "${sign}000$absN";
}

String twoDigits(int n) {
  if (n >= 10) return "$n";
  return "0$n";
}

String formatDateTime(DateTime time) {
  return "${fourDigits(time.year)}-${twoDigits(time.month)}-${twoDigits(time.day)}"
      " ${twoDigits(time.hour)}:${twoDigits(time.minute)}:${twoDigits(time.second)}";
}

/// 将Map<dynamic, dynamic>及其嵌套子map转换为Map<String, dynamic>
Map<String, dynamic> convertToMapStringDynamic(Map<dynamic, dynamic> map) {
  final Map<String, dynamic> result = {};
  map.forEach((key, value) {
    if (key is String) {
      if (value is Map) {
        result[key] = convertToMapStringDynamic(value as Map<dynamic, dynamic>);
      } else if (value is List) {
        result[key] = value.map((item) {
          if (item is Map) {
            return convertToMapStringDynamic(item as Map<dynamic, dynamic>);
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
