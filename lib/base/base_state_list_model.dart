///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 16:09:05
/// FilePath: /mrd_flutter_framworks/lib/base/base_state_list_model.dart
/// Description: 
///
import 'base_state_model.dart';
import 'uitls/log_utils.dart';

class UpdateListPage{
  ///刷新界面  error:是否是异常状态，errorMessage：界面提示异常信息
  updatePage(data,{bool error,String errorMessage}){}
}

/// 基于
abstract class BaseStatePagingListModel<T> extends BaseStateListModel<T> implements UpdateListPage {

  /// 第一次进入页面loading skeleton
  initLoadData() async {
    super.initLoadData();
    setLoading();
    await Future.delayed(Duration(milliseconds: 32));//服务器异常切换网络异常界面不刷新问题，猜测都是error，setLoading还没生效又setError导致不刷新
    await refresh(init: true);
  }

  // 下拉刷新
  refresh({bool init = false}){
    try {
      loadData();
    } catch (e, s) {
      if (init) mList.clear();
      logI('error--->\n' + e.toString());
      logI('statck--->\n' + s.toString());
      setError(null);
      assert((){
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      // setError(e, s);
    }
  }

  /// 下拉刷新 刷新界面
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  _updateFirstPage(data,{bool init = false,bool netError = false,String errorMessage}){
    try {
      if (data.isEmpty) {
        mList.clear();
        if(netError) setError( errorMessage); else setEmpty();
      } else {
        onCompleted(data);
        mList.clear();
        mList.addAll(data);
        setSuccess();
      }
    } catch (e, s) {
      if (init) mList.clear();
      logI('error--->\n' + e.toString());
      logI('statck--->\n' + s.toString());
      print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
      setError(null);
      // setError(e, s);
    }
  }

  ///刷新界面 error:是否是异常状态，errorMessage：界面提示异常信息
  updatePage(data,{bool error = false,String errorMessage}){
    if(!isDisposed){
      _updateFirstPage(data,errorMessage: errorMessage);
    }
  }


  // 加载数据
  loadData();

  onCompleted(List<T> data) {}
}


class BaseStateListModel<T> extends BaseStateModel{
  /// 页面数据
  List<T> mList = [];

  /// 第一次进入页面loading skeleton
  initLoadData() async {
    super.initLoadData();
  }

  addItem(T t){
    mList.add(t);
    notifyListeners();
  }

  addAllItem(List<T> t){
    mList.addAll(t);
    notifyListeners();
  }

  addFirstItem(T t){
    mList.insert(0, t);
    notifyListeners();
  }

  removeItem(T t){
    mList.remove(t);
    notifyListeners();
  }

  
}
