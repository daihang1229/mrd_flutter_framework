part of jd.mrd_flutter_frameworks;

/**
 * 手风琴折叠收起
 */
class JDWLExpansion extends StatefulWidget {
  Widget title;
  List<Widget> item;
  JDWLExpansion(this.title, this.item);

  @override
  _JDWLExpansionState createState() => new _JDWLExpansionState();

  /**
   * 生成标题控件
   */
  static Widget getTitleWidget(String title, {titleImagePath, titleImagePackage}) {
    Widget titleWdiget;
    if (titleImagePath != null && titleImagePath != '') {
      titleWdiget = new Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          new Image.asset(
            titleImagePath,
            package:
                titleImagePackage == null || titleImagePackage == '' ? null : titleImagePackage,
            width: 24.0,
            height: 24.0,
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(
              title,
              style: new TextStyle(
                  fontSize: 16.0, color: Color(0xff333333), fontWeight: FontWeight.w600),
            ),
          ),
        ],
      );
    } else {
      titleWdiget = Text(
        title,
        style: new TextStyle(fontSize: 16.0, color: Color(0xff333333), fontWeight: FontWeight.w600),
      );
    }
    return titleWdiget;
  }

  /**
   * 生成只有一行文字的item样式widget集合
   */
  static List<Widget> getOnlyTitleItemWidgetList(List<String> itemTitleList) {
    List<Widget> itemList = new List();
    if (itemTitleList.length <= 0) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item =
          getOnlyTitleItemWidget(itemTitleList.elementAt(i), i != 0, i == itemTitleList.length - 1);
      itemList.add(item);
    }
    return itemList;
  }

  /**
   * 生成只有一行文字的item且无分隔线样式widget集合
   */
  static List<Widget> getOnlyTitleNoDividerItemWidgetList(List<String> itemTitleList) {
    List<Widget> itemList = new List();
    if (itemTitleList.length <= 0) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item = getOnlyTitleItemWidget(itemTitleList.elementAt(i), true, true);
      itemList.add(item);
    }
    return itemList;
  }

  /**
   * 生成有圆点只有一行文字的item样式widget集合
   */
  static List<Widget> getDotOnlyTitleItemWidgetList(List<String> itemTitleList) {
    List<Widget> itemList = new List();
    if (itemTitleList.length <= 0) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item = getDotOnlyTitleItemWidget(
          itemTitleList.elementAt(i), i != 0, i == itemTitleList.length - 1);
      itemList.add(item);
    }
    return itemList;
  }

  /**
   * 生成有圆点只有一行文字的item样式widget集合
   */
  static List<Widget> getDotOnlyTitleNoDividerItemWidgetList(List<String> itemTitleList) {
    List<Widget> itemList = new List();
    if (itemTitleList.length <= 0) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item = getDotOnlyTitleItemWidget(itemTitleList.elementAt(i), true, true);
      itemList.add(item);
    }
    return itemList;
  }

  /**
   * 生成一个只有一行文本的widget
   * topDividerOffstage 是控制文本上面的分割线显示和隐藏的，true为隐藏 false为显示
   * bottomDividerOffstage 是控制文本下面的分割线显示和隐藏的，true为隐藏 false为显示
   */
  static Widget getOnlyTitleItemWidget(
      String title, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = new Container(
      width: double.infinity,
      color: Colors.white,
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          new Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: new Offstage(
              offstage: topDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 29.0),
            child: new Text(
              title,
              style: new TextStyle(
                  fontSize: 14.0, color: Color(0xff333333), fontWeight: FontWeight.w300),
            ),
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 29.0, top: 12.0),
            child: new Offstage(
              offstage: bottomDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
        ],
      ),
    );
    return item;
  }

  /**
   * 生成有圆点只有一行文字的item样式widget
   * topDividerOffstage 是控制文本上面的分割线显示和隐藏的，true为隐藏 false为显示
   * bottomDividerOffstage 是控制文本下面的分割线显示和隐藏的，true为隐藏 false为显示
   */
  static Widget getDotOnlyTitleItemWidget(
      String title, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = new Container(
      width: double.infinity,
      color: Colors.white,
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: new Offstage(
              offstage: topDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          new Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              new Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: new Container(
                  width: 4.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    color: Color(0xffCCCCCC),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              new Text(title),
            ],
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: new Offstage(
              offstage: bottomDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
        ],
      ),
    );
    return item;
  }

  /**
   * 生成左边icon右边文字的item样式widget
   * topDividerOffstage 是控制文本上面的分割线显示和隐藏的，true为隐藏 false为显示
   * bottomDividerOffstage 是控制文本下面的分割线显示和隐藏的，true为隐藏 false为显示
   */
  static Widget getIconTitleItemWidget(String title, String titleImagePath,
      String titleImagePackage, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = new Container(
      width: double.infinity,
      color: Colors.white,
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: new Offstage(
              offstage: topDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          new Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              new Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: Image.asset(
                  titleImagePath,
                  package: titleImagePackage == null || titleImagePackage == ''
                      ? null
                      : titleImagePackage,
                  width: 24.0,
                  height: 24.0,
                ),
              ),
              new Text(
                title,
                style: new TextStyle(
                  color: Color(0xff000000),
                  fontSize: 14.0,
                ),
              ),
            ],
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: new Offstage(
              offstage: bottomDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
        ],
      ),
    );
    return item;
  }

  /**
   * 生成左边icon右边两行文字的item样式widget
   * topDividerOffstage 是控制文本上面的分割线显示和隐藏的，true为隐藏 false为显示
   * bottomDividerOffstage 是控制文本下面的分割线显示和隐藏的，true为隐藏 false为显示
   */
  static Widget getIconTowTitleItemWidget(String title, String subTitle, String titleImagePath,
      String titleImagePackage, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = new Container(
      width: double.infinity,
      color: Colors.white,
      child: new Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: new Offstage(
              offstage: topDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          new Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              new Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: Image.asset(
                  titleImagePath,
                  package: titleImagePackage == null || titleImagePackage == ''
                      ? null
                      : titleImagePackage,
                  width: 24.0,
                  height: 24.0,
                ),
              ),
              new Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  new Text(
                    title,
                    style: new TextStyle(
                      color: Color(0xff000000),
                      fontSize: 14.0,
                    ),
                  ),
                  new Text(
                    subTitle,
                    style: new TextStyle(
                      color: Color(0xff999999),
                      fontSize: 10.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          new Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: new Offstage(
              offstage: bottomDividerOffstage,
              child: new Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
        ],
      ),
    );
    return item;
  }
}

class _JDWLExpansionState extends State<JDWLExpansion> {
  @override
  Widget build(BuildContext context) {
//    return new Scaffold(
//      body: new ListView(
//          shrinkWrap:true,
//        physics: NeverScrollableScrollPhysics(),
//        children: <Widget>[
//          new JDExpansionTile(
//            title: widget.title,
//            backgroundColor: Colors.white,
//            children: widget.item,
//          ),
//        ],
//      ),
//    );
    return new ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: <Widget>[
        new JDExpansionTile(
          title: widget.title,
          backgroundColor: Colors.white,
          children: widget.item,
        ),
      ],
    );
  }
}

const Duration _kExpand = Duration(milliseconds: 200);

/// A single-line [ListTile] with a trailing button that expands or collapses
/// the tile to reveal or hide the [children].
///
/// This widget is typically used with [ListView] to create an
/// "expand / collapse" list entry. When used with scrolling widgets like
/// [ListView], a unique [PageStorageKey] must be specified to enable the
/// [ExpansionTile] to save and restore its expanded state when it is scrolled
/// in and out of view.
///
/// See also:
///
///  * [ListTile], useful for creating expansion tile [children] when the
///    expansion tile represents a sublist.
///  * The "Expand/collapse" section of
///    <https://material.io/guidelines/components/lists-controls.html>.
class JDExpansionTile extends StatefulWidget {
  /// Creates a single-line [ListTile] with a trailing button that expands or collapses
  /// the tile to reveal or hide the [children]. The [initiallyExpanded] property must
  /// be non-null.
  const JDExpansionTile({
    Key key,
    this.leading,
    @required this.title,
    this.backgroundColor,
    this.onExpansionChanged,
    this.children = const <Widget>[],
    this.trailing,
    this.initiallyExpanded = false,
  })  : assert(initiallyExpanded != null),
        super(key: key);

  /// A widget to display before the title.
  ///
  /// Typically a [CircleAvatar] widget.
  final Widget leading;

  /// The primary content of the list item.
  ///
  /// Typically a [Text] widget.
  final Widget title;

  /// Called when the tile expands or collapses.
  ///
  /// When the tile starts expanding, this function is called with the value
  /// true. When the tile starts collapsing, this function is called with
  /// the value false.
  final ValueChanged<bool> onExpansionChanged;

  /// The widgets that are displayed when the tile expands.
  ///
  /// Typically [ListTile] widgets.
  final List<Widget> children;

  /// The color to display behind the sublist when expanded.
  final Color backgroundColor;

  /// A widget to display instead of a rotating arrow icon.
  final Widget trailing;

  /// Specifies if the list tile is initially expanded (true) or collapsed (false, the default).
  final bool initiallyExpanded;

  @override
  _JDExpansionTileState createState() => _JDExpansionTileState();
}

class _JDExpansionTileState extends State<JDExpansionTile> with SingleTickerProviderStateMixin {
  static final Animatable<double> _easeOutTween = CurveTween(curve: Curves.easeOut);
  static final Animatable<double> _easeInTween = CurveTween(curve: Curves.easeIn);
  static final Animatable<double> _halfTween = Tween<double>(begin: 0.0, end: 0.5);

  final ColorTween _borderColorTween = ColorTween();
  final ColorTween _headerColorTween = ColorTween();
  final ColorTween _iconColorTween = ColorTween();
  final ColorTween _backgroundColorTween = ColorTween();

  AnimationController _controller;
  Animation<double> _iconTurns;
  Animation<double> _heightFactor;
  Animation<Color> _borderColor;
  Animation<Color> _headerColor;
  Animation<Color> _iconColor;
  Animation<Color> _backgroundColor;

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: _kExpand, vsync: this);
    _heightFactor = _controller.drive(_easeInTween);
    _iconTurns = _controller.drive(_halfTween.chain(_easeInTween));
    _borderColor = _controller.drive(_borderColorTween.chain(_easeOutTween));
    _headerColor = _controller.drive(_headerColorTween.chain(_easeInTween));
    _iconColor = _controller.drive(_iconColorTween.chain(_easeInTween));
    _backgroundColor = _controller.drive(_backgroundColorTween.chain(_easeOutTween));

    _isExpanded = PageStorage.of(context)?.readState(context) ?? widget.initiallyExpanded;
    if (_isExpanded) _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse().then<void>((void value) {
          if (!mounted) return;
          setState(() {
            // Rebuild without widget.children.
          });
        });
      }
      PageStorage.of(context)?.writeState(context, _isExpanded);
    });
    if (widget.onExpansionChanged != null) widget.onExpansionChanged(_isExpanded);
  }

  Widget _buildChildren(BuildContext context, Widget child) {
//    final Color borderSideColor = _borderColor.value ?? Colors.transparent;
    final Color borderSideColor = Color(0xffEEEEEE); //边框颜色
//    final Color titleColor = _headerColor.value;
    final Color titleColor = Color(0xff333333);

    return Container(
      color: Colors.white,
//      decoration: BoxDecoration(
////          color: _backgroundColor.value ?? Colors.transparent,
//          color: Colors.white,
//          border: Border(
//            top: BorderSide(color: borderSideColor),
//            bottom: BorderSide(color: borderSideColor),
//          )
//      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconTheme.merge(
              data: IconThemeData(color: _iconColor.value),
//            child: ListTile(
//              onTap: _handleTap,
//              leading: widget.leading,
//              title: DefaultTextStyle(
//                style: Theme.of(context).textTheme.subhead.copyWith(color: titleColor),
//                child: widget.title,
//              ),
//              trailing: widget.trailing ?? RotationTransition(
//                turns: _iconTurns,
//                child: const Icon(Icons.expand_more),
//              ),
//            ),
              child: new GestureDetector(
                onTap: _handleTap,
                behavior: HitTestBehavior.opaque,
                child: new Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                    top: 6.5,
                    bottom: 6.5,
                    left: 14.5,
                    right: 5.5,
                  ),
                  child: new Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      widget.title,
                      RotationTransition(
                        turns: _iconTurns,
                        child: const Icon(Icons.expand_more),
                      ),
                    ],
                  ),
                ),
              )),
          ClipRect(
            child: Align(
              heightFactor: _heightFactor.value,
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    final ThemeData theme = Theme.of(context);
    _borderColorTween..end = theme.dividerColor;
    _headerColorTween
      ..begin = theme.textTheme.subhead.color
      ..end = theme.accentColor;
//    _iconColorTween
//      ..begin = theme.unselectedWidgetColor
//      ..end = theme.accentColor;
    _iconColorTween
      ..begin = Color(0xff333333)
      ..end = Color(0xff999999);
    _backgroundColorTween..end = widget.backgroundColor;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final bool closed = !_isExpanded && _controller.isDismissed;
    return AnimatedBuilder(
      animation: _controller.view,
      builder: _buildChildren,
      child: closed ? null : Column(children: widget.children),
    );
  }
}
