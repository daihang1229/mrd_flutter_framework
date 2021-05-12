///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 16:19:47
/// FilePath: /mrd_flutter_framworks/lib/base/base_state_refresh_list_model.dart
/// Description:
///
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:mrd_flutter_framworks/base/uitls/log_utils.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'base_state_list_model.dart';

const PAGESIZE = 15;

mixin RefreshWithCommon {
  RefreshController _refreshController = RefreshController(initialRefresh: false);
  RefreshController get refreshController => _refreshController;

  ///list 滚动监听
  ScrollController _scrollController = ScrollController(initialScrollOffset: 0);
  ScrollController get scrollController => _scrollController;

  /// 分页第一页页码
  static const int pageNumFirst = 1;

  /// 分页条目数量
  int pageSize = PAGESIZE;

  /// 当前页码
  int _currentPageNum = pageNumFirst;
  get mPageNum => _currentPageNum;
  int _replacePage = -1; //要替换的某一页
  get replacePage => _replacePage;

  @protected
  setPageSize(int size) {
    pageSize = size;
  }

  //点击某一行的时候要传入参数
  void clickPageWithIndex(int index) {
    logD('RefreshWithCommon 点击的行数==$index',needcallInfo: false);
    _replacePage = (index / pageSize).floor() + 1;
    logD('RefreshWithCommon 点击的页数==$replacePage',needcallInfo: false);
  }

  ///返回结果要处理 [resultList]最终的列表 [responseList]某次的返回的数据
  ///最终[resultList]是给用户用的
  void dealReplacePage(List resultList, List responseList) {
    if (resultList == null) {
      resultList = List();
    }
    if (replacePage == -1) {
      if (_replacePage == 1) {
        resultList.clear();
      }
      resultList.addAll(responseList);
      return;
    }
    int relpacePageSize = replacePage * pageSize;
    if (resultList.length >= relpacePageSize) {
      //替换中间页面
      resultList.replaceRange(relpacePageSize - pageSize, relpacePageSize, responseList);
    } else {
      // 此时再判断当前页面是否是新的一页还是最后一页，最后一页要删除之前最后一页的数据
      if ((resultList.length / pageSize).ceil() == replacePage) {
        resultList.removeRange(relpacePageSize - pageSize, resultList.length);
      }
      resultList.addAll(responseList);
    }
    _replacePage = -1;
  }
}

/// 基于
abstract class ViewStateRefreshListModel<T> extends BaseStatePagingListModel<T> with RefreshWithCommon {
  bool isRefresh = true;

  /// 第一次进入页面loading skeleton
  initLoadData() async {
    super.initLoadData();
    setLoading();
    refresh(init: true);
  }

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  refresh({bool init = false}) {
    try {
      isRefresh = true;
      _currentPageNum = RefreshWithCommon.pageNumFirst;
      loadData(pageNum: RefreshWithCommon.pageNumFirst);
    } catch (e, s) {
      /// 页面已经加载了数据,如果刷新报错,不应该直接跳转错误页面
      /// 而是显示之前的页面数据.给出错误提示
      if (init) mList.clear();
      refreshController.refreshFailed();
      setError(null);
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      // setError(e, s);
      return null;
    }
  }

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  _updateFirstPage(data, {bool init = false, bool error = false, String errorMessage}) {
    try {
      if (data.isEmpty) {
        refreshController.refreshCompleted(resetFooterState: true);
        mList.clear();
        if (error)
          setError(errorMessage);
        else
          setEmpty();
      } else {
        onCompleted(data);
        mList.clear();
        mList.addAll(data);
        refreshController.refreshCompleted();
        // 小于分页的数量,禁止上拉加载更多
        if (data.length < pageSize) {
          refreshController.loadNoData();
        } else {
          //防止上次上拉加载更多失败,需要重置状态
          refreshController.loadComplete();
        }
        setSuccess();
      }
    } catch (e, s) {
      /// 页面已经加载了数据,如果刷新报错,不应该直接跳转错误页面
      /// 而是显示之前的页面数据.给出错误提示
      if (init) mList.clear();
      refreshController.refreshFailed();
      setError(null);
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      // setError(e, s);
    }
  }

  /// 上拉加载更多
  loadMore() async {
    try {
      isRefresh = false;
      loadData(pageNum: ++_currentPageNum);
    } catch (e, s) {
      _currentPageNum--;
      refreshController.loadFailed();
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      return null;
    }
  }

  /// 替换某一页
  onreloadReplacePage() async {
    try {
      loadData(pageNum: replacePage);
    } catch (e, s) {
      refreshController.loadFailed();
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      return null;
    }
  }

  ///替换页面的时候的刷新
  updateReplacePage(data, {bool error = false, String errorMessage}) {
    if (!isDisposed) {
      try {
        if (data.isEmpty) {
          if (!error) ToastUtils.openToast(errorMessage);
        } else {
          onCompleted(data);
          dealReplacePage(mList, data);
          notifyListeners();
        }
        return data;
      } catch (e, s) {
        assert(() {
          print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
          return true;
        }());
        return null;
      }
    }
  }

  /// 上拉加载更多
  _updateMorePage(data, {bool error = false}) {
    try {
      if (data.isEmpty) {
        _currentPageNum--;
        if (!error)
          refreshController.loadNoData();
        else
          refreshController.loadFailed();
      } else {
        onCompleted(data);
        mList.addAll(data);
        if (data.length < pageSize) {
          refreshController.loadNoData();
        } else {
          refreshController.loadComplete();
        }
        notifyListeners();
      }
      return data;
    } catch (e, s) {
      _currentPageNum--;
      refreshController.loadFailed();
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      return null;
    }
  }

  ///刷新界面   error:是否是异常状态，errorMessage：界面提示异常信息
  updatePage(data, {bool error = false, String errorMessage}) {
    if (!isDisposed) {
      if (isRefresh) {
        _updateFirstPage(data, error: error, errorMessage: errorMessage);
      } else {
        _updateMorePage(
          data,
          error: error,
        );
      }
    }
  }

  // 加载数据
  loadData({int pageNum});

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

/// 分页baseModel 同步处理数据
abstract class BaseStateFutureRefreshListModel<T> extends BaseStateListModel<T> with RefreshWithCommon {
  /// 第一次进入页面loading skeleton
  initLoadData() async {
    super.initLoadData();
    setLoading();
    await Future.delayed(Duration(milliseconds: 32)); //服务器异常切换网络异常界面不刷新问题，猜测都是error，setLoading还没生效又setError导致不刷新
    await refresh(init: true);
  }

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  Future<List<T>> refresh({bool init = false}) async {
    try {
      _currentPageNum = RefreshWithCommon.pageNumFirst;
      var data = await loadData(pageNum: RefreshWithCommon.pageNumFirst);
      if (data == null) {
        refreshController.loadFailed();
        setError(null);
        return null;
      }
      if (data.runtimeType == String) {
        refreshController.loadFailed();
        String errorMessage = data;
        setError(errorMessage);
        return null;
      }
      List<T> list = data;
      if (list.isEmpty) {
        refreshController.refreshCompleted(resetFooterState: true);
        mList.clear();
        setEmpty();
      } else {
        onCompleted(list);
        mList.clear();
        mList.addAll(list);
        refreshController.refreshCompleted();
        // 小于分页的数量,禁止上拉加载更多
        if (list.length < pageSize) {
          refreshController.loadNoData();
        } else {
          //防止上次上拉加载更多失败,需要重置状态
          refreshController.loadComplete();
        }
        setSuccess();
      }
      return list;
    } catch (e, s) {
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());

      /// 页面已经加载了数据,如果刷新报错,不应该直接跳转错误页面
      /// 而是显示之前的页面数据.给出错误提示
      mList.clear(); //if (init)
      refreshController.refreshFailed();
      setError(null);
      return null;
    }
  }

  /// 替换某一页
  ///
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  Future<List<T>> onreloadReplacePage() async {
    try {
      var data = await loadData(pageNum: _replacePage);
      if (data == null) {
        return null;
      }
      if (data.runtimeType == String) {
        String errorMessage = data;
        ToastUtils.openToast(errorMessage);
        return null;
      }
      List<T> list = data;
      if (list.isEmpty) {
        String errorMessage = '暂无数据';
        ToastUtils.openToast(errorMessage);
        return list;
      } else {
        onCompleted(list);
        dealReplacePage(mList, list);
        notifyListeners();
      }
      return data;
    } catch (e, s) {
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      debugPrint('error--->\n' + e.toString());
      debugPrint('statck--->\n' + s.toString());
      return null;
    }
  }

  /// 上拉加载更多
  Future<List<T>> loadMore() async {
    try {
      var data = await loadData(pageNum: ++_currentPageNum);
      if (data == null) {
        _currentPageNum--;
        refreshController.loadFailed();
        return null;
      }
      if (data.runtimeType == String) {
        _currentPageNum--;
        refreshController.loadFailed();
        String errorMessage = data;
        ToastUtils.openToast(errorMessage);
        return null;
      }
      List<T> list = data;
      if (list.isEmpty) {
        _currentPageNum--;
        refreshController.loadNoData();
      } else {
        onCompleted(list);
        _updateList(list);
        // list.addAll(data);
        if (list.length < pageSize) {
          refreshController.loadNoData();
        } else {
          refreshController.loadComplete();
        }
        notifyListeners();
      }
      return list;
    } catch (e, s) {
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      _currentPageNum--;
      refreshController.loadFailed();
      debugPrint('error--->\n' + e.toString());
      debugPrint('statck--->\n' + s.toString());
      return null;
    }
  }

  ///更新列表
  _updateList(data) {
    mList.addAll(data);
  }

  // 加载数据
  Future<dynamic> loadData({int pageNum});

  onCompleted(List<T> data) {}

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

/// 分页baseModel
/// 同步处理数据
/// pc分页模式
abstract class BaseStatePCFutureRefreshListModel<T> extends BaseStateListModel<T> {
  /// 分页第一页页码
  static const int pageNumFirst = 1;

  RefreshController _refreshController = RefreshController(initialRefresh: false);
  RefreshController get refreshController => _refreshController;

  ///list 滚动监听
  ScrollController _scrollController = ScrollController(initialScrollOffset: 0);
  ScrollController get scrollController => _scrollController;

  bool _isTop = true;
  get isTop => _isTop;
  set isTop(top) {
    _isTop = top;
    notifyListeners();
  }

  bool _isBottom = false;
  get isBottom => _isBottom;
  set isBottom(bottom) {
    _isBottom = bottom;
    notifyListeners();
  }

  get curPageNum {
    return "当前展示第${mPageSize * (mPageNum - 1) + 1}-${mPageSize * mPageNum}单";
  }

  get upLoadPageNum {
    if (refreshController.footerMode.value == LoadStatus.noMore) return "";
    return "上拉展示第${mPageSize * (mPageNum) + 1}-${mPageSize * (mPageNum + 1)}单";
  }

  get downLoadPageNum {
    if (mPageNum <= 1) return "";
    return "下拉展示第${mPageSize * (mPageNum - 2) + 1}-${mPageSize * (mPageNum - 1)}单";
  }

  ///是否需要更新list,解决select不刷新的问题。
  bool needUpdateList = false;

  /// 当前页码
  int currentPageNum = pageNumFirst;
  int pageSize = PAGESIZE;
  get mPageSize => PAGESIZE;

  get mPageNum => currentPageNum;

  @protected
  setPageSize(int size) {
    pageSize = size;
  }

  /// 页面数据
  List<T> listOld = [];

  init(params) {
    super.init(params);
    scrollController.addListener(_updateBtnListener);
  }

  ///更新按钮显示
  _updateBtnListener() {
    if (scrollController.position.pixels < 15) {
      if (!isTop) isTop = true;
    } else {
      if (isTop) isTop = false;
    }

    if (scrollController.position.pixels > scrollController.position.maxScrollExtent - 15) {
      if (!isBottom) isBottom = true;
    } else {
      if (isBottom) isBottom = false;
    }
  }

  @override
  void dispose() {
    scrollController?.removeListener(_updateBtnListener);
    _refreshController.dispose();
    super.dispose();
  }

  /// 第一次进入页面loading skeleton
  // ignore: must_call_super
  initLoadData() async {
    setLoading();
    await Future.delayed(Duration(milliseconds: 32)); //服务器异常切换网络异常界面不刷新问题，猜测都是error，setLoading还没生效又setError导致不刷新
    await refresh(init: true);
    // setSuccess();
  }

  /// 下拉刷新
  ///
  /// [init] 是否是第一次加载
  /// true:  Error时,需要跳转页面
  /// false: Error时,不需要跳转页面,直接给出提示
  Future<List<T>> refresh({bool init = false}) async {
    try {
      currentPageNum--;
      bool lastPageIsFirstPage = false;
      if (currentPageNum < 1) {
        lastPageIsFirstPage = true;
        currentPageNum = pageNumFirst;
      }
      var data = await loadData(pageNum: currentPageNum);
      if (data == null) {
        refreshController.loadFailed();
        setError(null);
        return null;
      }
      if (data.isEmpty) {
        refreshController.refreshCompleted(resetFooterState: true);
        mList.clear();
        setEmpty();
      } else {
        onCompleted(data);
        needUpdateList = true;
        mList.clear();
        mList.addAll(data);
        refreshController.refreshCompleted();
        // 小于分页的数量,禁止上拉加载更多
        if (data.length < mPageSize) {
          refreshController.loadNoData();
        } else {
          //防止上次上拉加载更多失败,需要重置状态
          refreshController.loadComplete();
        }
        setSuccess();
        SchedulerBinding.instance.addPostFrameCallback((_) async {
          if (!lastPageIsFirstPage) {
            notifyListeners();
            SchedulerBinding.instance.addPostFrameCallback((_) async {
              if (!lastPageIsFirstPage) {
                scrollController.jumpTo(_scrollController.position.maxScrollExtent);
              }
            });
          }
        });
      }
      return data;
    } catch (e, s) {
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());

      /// 页面已经加载了数据,如果刷新报错,不应该直接跳转错误页面
      /// 而是显示之前的页面数据.给出错误提示
      mList.clear(); //if (init)
      refreshController.refreshFailed();
      setError(null);
      return null;
    }
  }

  /// 上拉加载更多
  Future<List<T>> loadMore() async {
    try {
      var data = await loadData(pageNum: ++currentPageNum);
      if (data == null) {
        currentPageNum--;
        refreshController.loadFailed();
        return null;
      }
      if (data.isEmpty) {
        currentPageNum--;
        refreshController.loadNoData();
      } else {
        onCompleted(data);
        needUpdateList = true;
        mList.clear();
        mList.addAll(data);
        if (data.length < mPageSize) {
          refreshController.loadNoData();
        } else {
          refreshController.loadComplete();
        }
        SchedulerBinding.instance.addPostFrameCallback((_) {
          notifyListeners();
          SchedulerBinding.instance.addPostFrameCallback((_) {
            scrollController.jumpTo(0);
          });
        });
        notifyListeners();
      }
      return data;
    } catch (e, s) {
      assert(() {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! error ViewStateRefreshListModel     e = $e   s = $s");
        return true;
      }());
      currentPageNum--;
      refreshController.loadFailed();
      debugPrint('error--->\n' + e.toString());
      debugPrint('statck--->\n' + s.toString());
      return null;
    }
  }

  // 加载数据
  Future<List<T>> loadData({int pageNum});

  onCompleted(List<T> data) {}
}
