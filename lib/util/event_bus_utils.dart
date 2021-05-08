part of jd.mrd_flutter_frameworks;

typedef void RequstHandler(dynamic d);

/*
  简易的EventBus,主要用于回调widget方法
 */
class EventBusUtils {
  static Map<String, List<RequstHandler>> list;

  static Map<String, List<RequstHandler>> getInstance() {
    if (list == null) {
      list = Map();
    }
    return list;
  }

  static void register(String key, RequstHandler requstHandle) {
    if (!getInstance().containsKey(key)) {
      List<RequstHandler> requstHandlerList = List();
      requstHandlerList.add(requstHandle);
      getInstance().addAll({key: requstHandlerList});
    } else {
      getInstance()[key].add(requstHandle);
    }
  }

  static void registerHandleList(String key, List<RequstHandler> requstHandleList) {
    if (!getInstance().containsKey(key)) {
      getInstance().addAll({key: requstHandleList});
    } else {
      getInstance()[key].addAll(requstHandleList);
    }
  }

  static void unRegister(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler> requstHandleList = getInstance()[key];
      requstHandleList.removeLast();
//      requstHandleList.clear();
      if (requstHandleList.length == 0) {
        getInstance().remove(key);
      }
    }
  }

  static void callMethod(String key) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler> requstHandleList = getInstance()[key];
      requstHandleList.forEach((handle) {
        handle('');
      });
    }
  }

  /**
   * 可以设置回调方法入参
   */
  static void callMethodResult(String key, dynamic d) {
    if (getInstance().containsKey(key)) {
      List<RequstHandler> list = getInstance()[key];
      // requstHandleList.forEach((handle){
      //   handle(d);
      // });
      if (list == null) return;
      int len = list.length - 1;
      //反向遍历，防止订阅者在回调中移除自身带来的下标错位
      for (var i = len; i > -1; --i) {
        list[i](d);
      }
    }
  }
}
