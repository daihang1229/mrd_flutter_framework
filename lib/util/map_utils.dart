part of jd.mrd_flutter_frameworks;

/*
   检查map类型合法性
 */
class MapUtils {
  static Map<Object, Object> checkMapEmpty(Map<Object, Object> map) {
    if (map == null) {
      return {};
    }
    return map;
  }
}
