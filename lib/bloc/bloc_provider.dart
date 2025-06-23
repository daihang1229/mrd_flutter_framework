part of jd.mrd_flutter_frameworks;

/// AbstractBaseBloc - BLoC模式基础抽象类
///
/// 提供业务逻辑组件(BLoC)的基础接口，用于处理数据获取、刷新和加载更多等操作
/// 继承自ChangeNotifier，支持数据变化通知机制
///
/// 核心功能:
/// - 数据获取接口
/// - 下拉刷新接口
/// - 上拉加载更多接口
/// - 资源释放接口
abstract class AbstractBaseBloc extends ChangeNotifier {
  /// 获取数据
  ///
  /// 用于初始加载或指定页码的数据获取
  ///
  /// 参数:
  /// - params: dynamic 请求参数
  /// - page: int? 页码，用于分页加载
  ///
  /// 返回值:
  /// - Future? 异步操作结果
  Future? getData({dynamic params, int? page});

  /// 下拉刷新
  ///
  /// 用于处理列表下拉刷新操作，通常重置页码并重新获取第一页数据
  ///
  /// 参数:
  /// - params: dynamic 请求参数
  ///
  /// 返回值:
  /// - Future? 异步操作结果
  Future? onRefresh({dynamic params});

  /// 上拉加载更多
  ///
  /// 用于处理列表上拉加载更多操作，通常增加页码并获取下一页数据
  ///
  /// 参数:
  /// - params: dynamic 请求参数
  ///
  /// 返回值:
  /// - Future? 异步操作结果
  Future? onLoadMore({dynamic params});

  /// 释放资源
  ///
  /// 清理订阅、取消网络请求等资源释放操作
  @override
  void dispose();
}

/// AbstractBaseBlocMix - 分页数据处理混入类
///
/// 实现下拉刷新和替换特定页面数据的功能
/// 提供分页数据的管理和处理逻辑
///
/// 使用方法:
/// ```dart
/// class MyBloc extends AbstractBaseBloc with AbstractBaseBlocMix<MyDataType> {
///   // 实现抽象方法...
/// }
/// ```
///
/// 核心功能:
/// - 分页数据管理
/// - 特定页面数据刷新
/// - 点击项目后刷新对应页面
mixin AbstractBaseBlocMix<T> on AbstractBaseBloc {
  /// 当前页码
  int currentPage = -1;

  /// 每页数据条数
  int pageSize = 15;

  /// 总页数
  int totalPage = 0;

  /// 要替换的页码，默认为-1表示不替换
  int replacePage = -1;

  /// 刷新当前页
  ///
  /// 重新加载指定页码的数据，用于局部刷新
  ///
  /// 参数:
  /// - params: dynamic 请求参数
  ///
  /// 返回值:
  /// - Future? 异步操作结果
  Future? onreloadCurrentPage({dynamic params}) {
    return getData(params: params, page: replacePage);
  }

  /// 记录点击的项目索引并计算对应页码
  ///
  /// 当用户点击列表中的某一项时，计算该项所在的页码，用于后续刷新该页数据
  ///
  /// 参数:
  /// - index: int 点击的项目索引
  void clickPageWithIndex(int index) {
    logI('点击的行数==$index');
    replacePage = (index / pageSize).floor() + 1;
    logI('点击的页数==$replacePage');
  }

  /// 处理当前页数据
  ///
  /// 根据当前页码和替换页码，处理返回的数据列表
  /// 如果是替换模式，则替换指定页的数据；否则按正常分页逻辑处理
  ///
  /// 参数:
  /// - resultList: List<T>? 最终的数据列表，用于UI展示
  /// - responseList: List<T> 本次请求返回的数据列表
  void dealCurrentPage(List<T>? resultList, List<T> responseList) {
    resultList ??= [];
    if (replacePage == -1) {
      // 正常分页模式
      if (currentPage == 1) {
        resultList.clear();
      }
      resultList.addAll(responseList);
      return;
    }

    // 替换模式
    int relpacePageSize = replacePage * pageSize;
    if (resultList.length >= relpacePageSize) {
      // 替换中间页面的数据
      resultList.replaceRange(
          relpacePageSize - pageSize, relpacePageSize, responseList);
    } else {
      // 处理最后一页的情况
      if ((resultList.length / pageSize).ceil() == replacePage) {
        resultList.removeRange(relpacePageSize - pageSize, resultList.length);
      }
      resultList.addAll(responseList);
    }
    // 重置替换页码
    replacePage = -1;
  }
}

/// BlocProvider - BLoC提供者组件
///
/// 基于Provider模式实现的BLoC容器组件，用于在Widget树中提供和管理BLoC实例
/// 支持依赖注入和资源自动释放
///
/// 核心功能:
/// - BLoC实例的创建和管理
/// - 在Widget树中提供BLoC访问
/// - 组件销毁时自动释放BLoC资源
///
/// 使用示例:
/// ```dart
/// BlocProvider(
///   bloc: MyBloc(),
///   child: MyWidget(),
/// )
/// ```
class BlocProvider<T extends AbstractBaseBloc> extends StatefulWidget {
  /// 构造函数
  ///
  /// 参数:
  /// - key: Key? 组件键
  /// - child: Widget 子组件
  /// - bloc: T? BLoC实例
  /// - userDispose: bool 是否在组件销毁时释放BLoC资源，默认为true
  const BlocProvider({
    super.key,
    required this.child,
    this.bloc,
    this.userDispose = true,
  });

  /// BLoC实例
  final T? bloc;

  /// 子组件
  final Widget child;

  /// 是否在组件销毁时释放BLoC资源
  final bool userDispose;

  @override
  _BlocProviderState<T> createState() => _BlocProviderState<T>();

  /// 获取BLoC实例
  ///
  /// 从上下文中获取指定类型的BLoC实例
  ///
  /// 参数:
  /// - context: BuildContext 上下文
  /// - listen: bool 是否监听BLoC变化，默认为false
  ///
  /// 返回值:
  /// - T 指定类型的BLoC实例
  ///
  /// 使用示例:
  /// ```dart
  /// final myBloc = BlocProvider.of<MyBloc>(context);
  /// ```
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

/// BlocProvider的状态类
///
/// 管理BLoC的生命周期，确保在组件销毁时正确释放资源
class _BlocProviderState<T extends AbstractBaseBloc>
    extends State<BlocProvider<T>> {
  /// 释放资源
  ///
  /// 在组件销毁时，根据userDispose标志决定是否释放BLoC资源
  @override
  void dispose() {
    if (widget.userDispose && widget.bloc != null) widget.bloc!.dispose();
    super.dispose();
  }

  /// 构建组件
  ///
  /// 使用Provider.value提供BLoC实例
  @override
  Widget build(BuildContext context) {
    if (widget.bloc != null) {
      return ChangeNotifierProvider<T>.value(
          value: widget.bloc!, child: widget.child);
    }
    return Container();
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
