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
    return RefreshScaffoldState();
  }
}

///   with AutomaticKeepAliveClientMixin
class RefreshScaffoldState extends State<RefreshScaffold> {
  bool isShowFloatBtn = false;
  PullToRefresh.RefreshController _refreshController;

  @override
  void initState() {
    super.initState();
    _refreshController = PullToRefresh.RefreshController(initialRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: <Widget>[
        widget.data != null && widget.data.length == 0
            ? Container(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: () {
                    widget.onRefresh();
                  },
                  child: Text("暂无数据，点击可刷新"),
                ),
              )
            : Container(),
        RefreshIndicator(
          child: Offstage(
            offstage: widget.data == null || widget.data.isEmpty,
            child: PullToRefresh.SmartRefresher(
              child: widget.child ??
                  ListView.builder(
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
        Offstage(
          offstage: widget.data != null,
          child: Container(
            alignment: Alignment.center,
            child: ProgressView(),
          ),
        ),
      ],
    ));
  }
}
