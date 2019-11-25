part of jd.mrd_flutter_frameworks;



typedef void OnLoadMore();

class RefreshScaffold extends StatefulWidget {
  const RefreshScaffold(
      {Key key,
      this.isLoading,
      @required this.controller,
      this.enablePullUp: true,
      this.enablePulldown: true,
      this.onRefresh,
      this.onLoadMore,
      this.child,
      this.itemCount,
      this.itemBuilder,
      this.paddingTop: 0,
      this.data})
      : super(key: key);

  final bool isLoading;
  final PullToRefresh.RefreshController controller;
  final bool enablePullUp;
  final bool enablePulldown;
  final material.RefreshCallback onRefresh;
  final OnLoadMore onLoadMore;
  final Widget child;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double paddingTop;
  final List data;

  @override
  State<StatefulWidget> createState() {
    return new RefreshScaffoldState();
  }
}

///   with AutomaticKeepAliveClientMixin
class RefreshScaffoldState extends State<RefreshScaffold> {
  bool isShowFloatBtn = false;
  PullToRefresh.RefreshController _refreshController;
  @override
  void initState() {
    super.initState();
    _refreshController = PullToRefresh.RefreshController(initialRefresh:true);
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        body: new Stack(
      children: <Widget>[
        widget.data != null && widget.data.length == 0
            ? new Container(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: (){
                    widget.onRefresh();
                  },
                  child: new Text("暂无数据，点击可刷新"),),
              )
            : Container(),
        new RefreshIndicator(
          child: new Offstage(
            offstage: widget.data == null || widget.data.isEmpty,
            child: new PullToRefresh.SmartRefresher(
              child: widget.child ??
                  new ListView.builder(
                    padding: EdgeInsets.only(top: widget.paddingTop),
                    itemCount: widget.itemCount,
                    itemBuilder: widget.itemBuilder,
                  ),
//              header: PullToRefresh.WaterDropHeader(),
              footer: PullToRefresh.ClassicFooter(),
              enablePullDown: false,
              enablePullUp: widget.enablePullUp,
              onRefresh: widget.onLoadMore,
              controller: widget.controller,
            ),
          ),
          onRefresh: widget.onRefresh,
        ),
        new Offstage(
          offstage: widget.data != null,
          child: new Container(
            alignment: Alignment.center,
            child: new ProgressView(),
          ),
        ),
      ],
    ));
  }
}
