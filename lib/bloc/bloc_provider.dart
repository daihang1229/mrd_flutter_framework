part of jd.mrd_flutter_frameworks;

abstract class AbstractBaseBloc extends ChangeNotifier {
  Future? getData({dynamic params, int? page});

  Future? onRefresh({dynamic params});

  Future? onLoadMore({dynamic params});

  void dispose();
}

///
/// Author: liyanjun43
/// description: 实现下拉刷新替换的某一页接口数据
/// 使用方法 [with AbstractBaseBlocMix<T>]
/// 点击某一item的时候要执行 [clickPageWithIndex(index)] 记录点击的行，系统自动计算点击的是那一页
/// 接口返回的时候要使用[dealCurrentPage(resultList,responseList)] 自动处理替换数据，
/// 外部调用第一页不要做[resultList.clear()]操作，[dealCurrentPage]里已经做了，否则会影响结果
///
mixin AbstractBaseBlocMix<T> on AbstractBaseBloc {
  int currentPage = -1;
  int pageSize = 15;
  int totalPage = 0;
  int replacePage = -1; //要替换的某一页

//刷新某一页
  Future? onreloadCurrentPage({dynamic params}) {
    return getData(params: params, page: replacePage);
  }

//点击某一行的时候要传入参数
  void clickPageWithIndex(int index) {
    logI('点击的行数==$index');
    replacePage = (index / pageSize).floor() + 1;
    logI('点击的页数==$replacePage');
  }

  ///返回结果要处理 [resultList]最终的列表 [responseList]某次的返回的数据
  ///最终[resultList]是给用户用的
  void dealCurrentPage(List<T>? resultList, List<T> responseList) {
    if (resultList == null) {
      resultList = [];
    }
    if (replacePage == -1) {
      if (currentPage == 1) {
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
    replacePage = -1;
  }
}

class BlocProvider<T extends AbstractBaseBloc> extends StatefulWidget {
  BlocProvider({
    Key? key,
    required this.child,
    required this.bloc,
    this.userDispose: true,
  }) : super(key: key);

  final T bloc;
  final Widget child;
  final bool userDispose;

  @override
  _BlocProviderState<T> createState() => _BlocProviderState<T>();

  static T of<T extends AbstractBaseBloc>(
      BuildContext context, {
        bool listen = false,
      }) {
    return Provider.of<T>(context, listen: listen);

    // final type = _typeOf<_BlocProviderInheritedWidget<T>>();
    // _BlocProviderInheritedWidget<T> inheritedWidget = context.getElementForInheritedWidgetOfExactType()?.widget as _BlocProviderInheritedWidget<T>;
    // return inheritedWidget.bloc;
  }
}

class _BlocProviderState<T extends AbstractBaseBloc> extends State<BlocProvider<T>> {
  @override
  void dispose() {
    if (widget.userDispose) widget.bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>.value(value: widget.bloc, child: widget.child);

    // _BlocProviderInheritedWidget<T>(
    //   bloc: widget.bloc,
    //   child: widget.child,
    // );
  }
}

// class _BlocProviderInheritedWidget<T extends AbstractBaseBloc> extends InheritedWidget {
//   final T bloc;

//   _BlocProviderInheritedWidget({
//     Key? key,
//     required this.bloc,
//     required Widget child,
//   }) : super(key: key, child: child);

//   @override
//   bool updateShouldNotify(InheritedWidget oldWidget) => false;
// }
