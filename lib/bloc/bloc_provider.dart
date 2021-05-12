part of jd.mrd_flutter_frameworks;

abstract class AbstractBaseBloc {
  Future getData({dynamic params, int page});

  Future onRefresh({dynamic params});

  Future onLoadMore({dynamic params});

  void dispose();
}

mixin AbstractBaseBlocMix<T> on AbstractBaseBloc{
  
  int _currentPage;
  int _pageSize = 15;
  int _totalPage;

  set pageSize(int pageSize){
    _pageSize = pageSize;
  }

  Future onreloadCurrentPage({dynamic params}){
   return getData(params: params,page:_currentPage); 
  }

  void dealCurrentPage(List<T> resultList,List<T> responseList){
     if (_currentPage == 1) {
        resultList.addAll(responseList);
      }else {
        int relpacePageSize = _currentPage *_pageSize;
        if(resultList.length>=relpacePageSize){
          //替换中间页面
          resultList.replaceRange(relpacePageSize-_pageSize,relpacePageSize-1, responseList);
        }else{
          // 此时再判断当前页面是否是新的一页还是最后一页，最后一页要删除之前最后一页的数据
          if(resultList.length/_pageSize.ceil() == _currentPage){
            resultList.removeRange(relpacePageSize-_pageSize, resultList.length-1);
          } 
          resultList.addAll(responseList);
        }

      }
  }
}

class BlocProvider<T extends AbstractBaseBloc> extends StatefulWidget {
  BlocProvider({
    Key key,
    @required this.child,
    @required this.bloc,
    this.userDispose: true,
  }) : super(key: key);

  final T bloc;
  final Widget child;
  final bool userDispose;

  @override
  _BlocProviderState<T> createState() => _BlocProviderState<T>();

  static T of<T extends AbstractBaseBloc>(BuildContext context) {
    final type = _typeOf<_BlocProviderInheritedWidget<T>>();
    _BlocProviderInheritedWidget<T> inheritedWidget =
        context.ancestorInheritedElementForWidgetOfExactType(type)?.widget;
    return inheritedWidget?.bloc;
  }

  static Type _typeOf<T>() => T;
}

class _BlocProviderState<T extends AbstractBaseBloc> extends State<BlocProvider<T>> {
  @override
  void dispose() {
    if (widget.userDispose) widget.bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _BlocProviderInheritedWidget<T>(
      bloc: widget.bloc,
      child: widget.child,
    );
  }
}

class _BlocProviderInheritedWidget<T extends AbstractBaseBloc> extends InheritedWidget {
  final T bloc;

  _BlocProviderInheritedWidget({
    Key key,
    @required this.bloc,
    @required Widget child,
  }) : super(key: key, child: child);

  @override
  bool updateShouldNotify(InheritedWidget oldWidget) => false;
}
