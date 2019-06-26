part of jd.mrd_flutter_frameworks;

abstract class AbstractBaseBloc {
  Future getData({dynamic params, int page});

  Future onRefresh({dynamic params});

  Future onLoadMore({dynamic params});

  void dispose();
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
