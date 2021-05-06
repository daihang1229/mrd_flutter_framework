///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 16:00:47
/// FilePath: /mrd_flutter_framworks/lib/base/page/base_scope_widget.dart
/// Description: 
///
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../uitls/log_utils.dart';
import '../base_state_model.dart';
/*
 * 局部控件状态更改自刷新
 * selector 实现方式粒度更小的属性刷新
 */
class BaseScopePropertyWidget<T extends BaseStateModel, S> extends StatefulWidget {
  final ValueWidgetBuilder<S> builder;
  final S Function(BuildContext, T) selector;
  final T model;
  final Widget child;
  final Function(T model) onModelReady;
  final bool autoDispose;
  final String logTag;

  BaseScopePropertyWidget({
    Key key,
    @required this.model,
    @required this.selector,
    @required this.builder,
    this.child,
    this.onModelReady,
    this.autoDispose = true,
    this.logTag = "BaseScopePropertyWidget",
  }) : super(key: key);

  _BaseScopePropertyWidgetState<T,S> createState() => _BaseScopePropertyWidgetState<T,S>();
}

class _BaseScopePropertyWidgetState<T extends BaseStateModel,S>
    extends State<BaseScopePropertyWidget<T, S>> {
  bool _firstInit = true;

  @override
  void initState() {
    widget.onModelReady?.call(widget.model);
    assert((){
      logV("${widget.logTag}  initState");
      return true;
    }());
    super.initState();
  }

  ///initState获取字符串或者依赖资源会出错，在这里进行初始化操作
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_firstInit) {
      widget.model.init({});
      widget.model.initLoadData();
      _firstInit = false;
    }
  }

  @override
  void dispose() {
    if (widget.autoDispose) widget.model.dispose();
    assert((){
      logV("${widget.logTag}  dispose");
      return true;
    }());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert((){
      logV("${widget.logTag}  build");
      return true;
    }());
    return ChangeNotifierProvider<T>.value(
      value: widget.model,
      child: Builder(
        builder: (context){
          widget.model.context = context;
          return Selector<T, S>(
            selector: widget.selector,
            builder: widget.builder,
            child: widget.child,
          );
        },
      ),
    );
  }
}

/*
 * 局部控件状态更改自刷新
 * Consumer 实现方式
 */
class BaseScopeWidget<T extends BaseStateModel> extends StatefulWidget {
  final ValueWidgetBuilder<T> builder;
  final T model;
  final Widget child;
  final Function(T model) onModelReady;
  final bool autoDispose;

  BaseScopeWidget({
    Key key,
    @required this.builder,
    @required this.model,
    this.child,
    this.onModelReady,
    this.autoDispose: true,
  }) : super(key: key);

  _BaseScopeWidgetState<T> createState() => _BaseScopeWidgetState<T>();
}

class _BaseScopeWidgetState<T extends BaseStateModel>
    extends State<BaseScopeWidget<T>> {
  bool _firstInit = true;


  @override
  void initState() {
    widget.onModelReady?.call(widget.model);
    super.initState();
  }

  ///initState获取字符串或者依赖资源会出错，在这里进行初始化操作
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_firstInit) {
      widget.model.init({});
      widget.model.initLoadData();
      _firstInit = false;
    }
  }
  @override
  void dispose() {
    if (widget.autoDispose) widget.model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>.value(
      value: widget.model,
      child:Builder(
        builder: (context){
          widget.model.context = context;
          return Consumer<T>(
            builder: widget.builder,
            child: widget.child,
          );
        },
      ),
    );
  }
}

/*
 * 局部控件状态更改自刷新
 * Consumer 实现方式 多个状态控制更新
 */
class BaseScopeWidget2<A extends BaseStateModel, B extends BaseStateModel>
    extends StatefulWidget {
  final Widget Function(BuildContext context, A model1, B model2, Widget child)
  builder;
  final A model1;
  final B model2;
  final Widget child;
  final Function(A model1, B model2) onModelReady;
  final bool autoDispose;

  BaseScopeWidget2({
    Key key,
    @required this.builder,
    @required this.model1,
    @required this.model2,
    this.child,
    this.onModelReady,
    this.autoDispose,
  }) : super(key: key);

  _ProviderWidgetState2<A, B> createState() => _ProviderWidgetState2<A, B>();
}

class _ProviderWidgetState2<A extends BaseStateModel, B extends BaseStateModel>
    extends State<BaseScopeWidget2<A, B>> {

  @override
  void initState() {
    widget.model1.context = context;
    widget.model2.context = context;
    widget.onModelReady?.call(widget.model1, widget.model2);
    super.initState();
  }

  @override
  void dispose() {
    if (widget.autoDispose) {
      widget.model1.dispose();
      widget.model2.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider<A>.value(value: widget.model1),
          ChangeNotifierProvider<B>.value(value: widget.model2),
        ],
        child: Builder(
          builder: (context){
            widget.model1.context = context;
            widget.model2.context = context;
            return Consumer2<A, B>(
              builder: widget.builder,
              child: widget.child,
            );
          },
        ));
  }
}


