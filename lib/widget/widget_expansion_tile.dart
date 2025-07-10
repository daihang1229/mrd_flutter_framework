///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/widget_expansion_tile.dart
/// Description: 自定义可展开收起的列表项组件，提供手风琴效果的UI展示
///
part of '../mrd_flutter_framworks.dart';

/// JDWLExpansion - 手风琴折叠收起组件
///
/// 提供可展开收起的列表项组件，支持自定义标题和内容项
///
/// 核心功能:
/// - 可展开收起的列表项
/// - 支持自定义标题和内容项
/// - 提供多种预设的内容项样式
///
/// 使用场景:
/// - 需要展示可折叠内容的列表
/// - FAQ或分类内容展示
/// - 需要节省屏幕空间的场景
// ignore: must_be_immutable
class JDWLExpansion extends StatefulWidget {
  /// 标题组件
  Widget title;

  /// 内容项列表
  List<Widget> item;

  /// 构造函数
  ///
  /// 创建一个手风琴折叠收起组件
  ///
  /// 参数:
  /// - title: 标题组件
  /// - item: 内容项列表
  /// - key: 组件标识符，可选
  JDWLExpansion(this.title, this.item, {super.key});

  @override
  _JDWLExpansionState createState() => _JDWLExpansionState();

  /// 生成标题控件
  static Widget getTitleWidget(String title,
      {titleImagePath, titleImagePackage}) {
    Widget titleWdiget;
    if (titleImagePath != null && titleImagePath != '') {
      titleWdiget = Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Image.asset(
            titleImagePath,
            package: titleImagePackage == null || titleImagePackage == ''
                ? null
                : titleImagePackage,
            width: 24.0,
            height: 24.0,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(
              title,
              style: const TextStyle(
                  fontSize: 16.0,
                  color: Color(0xff333333),
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      );
    } else {
      titleWdiget = Text(
        title,
        style: const TextStyle(
            fontSize: 16.0,
            color: Color(0xff333333),
            fontWeight: FontWeight.w600),
      );
    }
    return titleWdiget;
  }

  /// 生成只有一行文字的item样式widget集合
  ///
  /// 根据提供的文本列表创建一组只包含标题的列表项，相邻项之间有分隔线
  ///
  /// 参数:
  /// - itemTitleList: 标题文本列表
  ///
  /// 返回值:
  /// - List<Widget> 构建的列表项组件集合
  static List<Widget> getOnlyTitleItemWidgetList(List<String> itemTitleList) {
    List<Widget> itemList = [];

    if (itemTitleList.isEmpty) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item = getOnlyTitleItemWidget(
          itemTitleList.elementAt(i), i != 0, i == itemTitleList.length - 1);
      itemList.add(item);
    }
    return itemList;
  }

  /// 生成只有一行文字的item且无分隔线样式widget集合
  static List<Widget> getOnlyTitleNoDividerItemWidgetList(
      List<String> itemTitleList) {
    List<Widget> itemList = [];
    if (itemTitleList.isEmpty) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item =
          getOnlyTitleItemWidget(itemTitleList.elementAt(i), true, true);
      itemList.add(item);
    }
    return itemList;
  }

  /// 生成有圆点只有一行文字的item样式widget集合
  ///
  /// 根据提供的文本列表创建一组带圆点标记的列表项，相邻项之间有分隔线
  ///
  /// 参数:
  /// - itemTitleList: 标题文本列表
  ///
  /// 返回值:
  /// - List<Widget> 构建的列表项组件集合
  static List<Widget> getDotOnlyTitleItemWidgetList(
      List<String> itemTitleList) {
    List<Widget> itemList = [];
    if (itemTitleList.isEmpty) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item = getDotOnlyTitleItemWidget(
          itemTitleList.elementAt(i), i != 0, i == itemTitleList.length - 1);
      itemList.add(item);
    }
    return itemList;
  }

  /// 生成有圆点只有一行文字的item样式widget集合（无分隔线）
  ///
  /// 根据提供的文本列表创建一组带圆点标记的列表项，不显示分隔线
  ///
  /// 参数:
  /// - itemTitleList: 标题文本列表
  ///
  /// 返回值:
  /// - List<Widget> 构建的列表项组件集合
  static List<Widget> getDotOnlyTitleNoDividerItemWidgetList(
      List<String> itemTitleList) {
    List<Widget> itemList = [];
    if (itemTitleList.isEmpty) {
      return itemList;
    }
    for (int i = 0; i < itemTitleList.length; i++) {
      Widget item =
          getDotOnlyTitleItemWidget(itemTitleList.elementAt(i), true, true);
      itemList.add(item);
    }
    return itemList;
  }

  /// 生成一个只有一行文本的列表项组件
  ///
  /// 创建一个只包含单行文本的列表项，可控制上下分隔线的显示
  ///
  /// 参数:
  /// - title: 显示的文本内容
  /// - topDividerOffstage: 控制上方分隔线显示状态，true为隐藏，false为显示
  /// - bottomDividerOffstage: 控制下方分隔线显示状态，true为隐藏，false为显示
  ///
  /// 返回值:
  /// - Widget 构建的列表项组件
  static Widget getOnlyTitleItemWidget(
      String title, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Offstage(
              offstage: topDividerOffstage,
              child: const Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 29.0),
            child: Text(
              title,
              style: const TextStyle(
                  fontSize: 14.0,
                  color: Color(0xff333333),
                  fontWeight: FontWeight.w300),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 29.0, top: 12.0),
            child: Offstage(
              offstage: bottomDividerOffstage,
              child: const Divider(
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

  /// 生成有圆点只有一行文字的item样式widget
  ///
  /// 创建一个带有圆点标记和单行文本的列表项，可控制上下分隔线的显示
  ///
  /// 参数:
  /// - title: 显示的文本内容
  /// - topDividerOffstage: 控制上方分隔线显示状态，true为隐藏，false为显示
  /// - bottomDividerOffstage: 控制下方分隔线显示状态，true为隐藏，false为显示
  ///
  /// 返回值:
  /// - Widget 构建的列表项组件
  static Widget getDotOnlyTitleItemWidget(
      String title, bool topDividerOffstage, bool bottomDividerOffstage) {
    Widget item = Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding:
                const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: Offstage(
              offstage: topDividerOffstage,
              child: const Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: Container(
                  width: 4.0,
                  height: 4.0,
                  decoration: const BoxDecoration(
                    color: Color(0xffCCCCCC),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Text(title),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: Offstage(
              offstage: bottomDividerOffstage,
              child: const Divider(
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

  /// 生成左边icon右边文字的item样式widget
  ///
  /// 创建一个左侧显示图标、右侧显示文本的列表项，可控制上下分隔线的显示
  ///
  /// 参数:
  /// - title: 显示的文本内容
  /// - titleImagePath: 图标资源路径
  /// - titleImagePackage: 图标资源所在包名
  /// - topDividerOffstage: 控制上方分隔线显示状态，true为隐藏，false为显示
  /// - bottomDividerOffstage: 控制下方分隔线显示状态，true为隐藏，false为显示
  ///
  /// 返回值:
  /// - Widget 构建的列表项组件
  static Widget getIconTitleItemWidget(
      String title,
      String titleImagePath,
      String titleImagePackage,
      bool topDividerOffstage,
      bool bottomDividerOffstage) {
    Widget item = Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding:
                const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: Offstage(
              offstage: topDividerOffstage,
              child: const Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: Image.asset(
                  titleImagePath,
                  package: titleImagePackage == '' ? null : titleImagePackage,
                  width: 24.0,
                  height: 24.0,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff000000),
                  fontSize: 14.0,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: Offstage(
              offstage: bottomDividerOffstage,
              child: const Divider(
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

  /// 生成左边icon右边两行文字的item样式widget
  ///
  /// 创建一个左侧显示图标、右侧显示主标题和副标题的列表项，可控制上下分隔线的显示
  ///
  /// 参数:
  /// - title: 主标题文本内容
  /// - subTitle: 副标题文本内容
  /// - titleImagePath: 图标资源路径
  /// - titleImagePackage: 图标资源所在包名
  /// - topDividerOffstage: 控制上方分隔线显示状态，true为隐藏，false为显示
  /// - bottomDividerOffstage: 控制下方分隔线显示状态，true为隐藏，false为显示
  ///
  /// 返回值:
  /// - Widget 构建的列表项组件
  static Widget getIconTowTitleItemWidget(
      String title,
      String subTitle,
      String titleImagePath,
      String titleImagePackage,
      bool topDividerOffstage,
      bool bottomDividerOffstage) {
    Widget item = Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding:
                const EdgeInsets.only(left: 10.0, bottom: 12.0, right: 10.0),
            child: Offstage(
              offstage: topDividerOffstage,
              child: const Divider(
                height: 1.0,
                color: Color(0xffEEEEEE),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 8.0),
                child: Image.asset(
                  titleImagePath,
                  package: titleImagePackage == '' ? null : titleImagePackage,
                  width: 24.0,
                  height: 24.0,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xff000000),
                      fontSize: 14.0,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: const TextStyle(
                      color: Color(0xff999999),
                      fontSize: 10.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 12.0, right: 10.0),
            child: Offstage(
              offstage: bottomDividerOffstage,
              child: const Divider(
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

/// _JDWLExpansionState - JDWLExpansion的状态类
///
/// 负责构建手风琴折叠收起组件的UI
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
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: <Widget>[
        JDExpansionTile(
          title: widget.title,
          backgroundColor: Colors.white,
          children: widget.item,
        ),
      ],
    );
  }
}

/// 展开/收起动画的持续时间
const Duration _kExpand = Duration(milliseconds: 200);

/// JDExpansionTile - 可展开收起的列表项组件
///
/// 一个带有尾部按钮的单行列表项，可以展开或收起以显示或隐藏子组件
///
/// 核心功能:
/// - 可展开收起的列表项
/// - 支持自定义标题、背景色和子组件
/// - 支持展开/收起状态的保存和恢复
/// - 提供展开/收起状态变化的回调
///
/// 使用场景:
/// - 创建"展开/收起"列表项
/// - 分类内容的展示
/// - 需要节省屏幕空间的场景
///
/// 当与滚动组件（如[ListView]）一起使用时，必须指定唯一的[PageStorageKey]，
/// 以便[JDExpansionTile]在滚动进出视图时保存和恢复其展开状态。
///
/// 另请参阅:
///
///  * [ListTile]，当展开项表示子列表时，用于创建展开项的[children]。
///  * Material Design指南中的"展开/收起"部分:
///    <https://material.io/guidelines/components/lists-controls.html>。
class JDExpansionTile extends StatefulWidget {
  /// 构造函数
  ///
  /// 创建一个带有尾部按钮的单行列表项，可以展开或收起以显示或隐藏子组件
  ///
  /// 参数:
  /// - key: 组件标识符，可选
  /// - leading: 标题前显示的组件，通常是一个CircleAvatar
  /// - title: 列表项的主要内容，通常是一个Text组件，必需参数
  /// - backgroundColor: 展开时子列表背景颜色
  /// - onExpansionChanged: 展开/收起状态变化时的回调函数
  /// - children: 展开时显示的子组件列表，默认为空列表
  /// - trailing: 自定义尾部组件，替代默认的旋转箭头图标
  /// - initiallyExpanded: 指定列表项初始是展开(true)还是收起(false)状态，默认为false
  ///
  /// [initiallyExpanded]属性必须非空
  const JDExpansionTile({
    super.key,
    this.leading,
    required this.title,
    this.backgroundColor,
    this.onExpansionChanged,
    this.children = const <Widget>[],
    this.trailing,
    this.initiallyExpanded = false,
  });

  /// A widget to display before the title.
  ///
  /// Typically a [CircleAvatar] widget.
  final Widget? leading;

  /// The primary content of the list item.
  ///
  /// Typically a [Text] widget.
  final Widget title;

  /// Called when the tile expands or collapses.
  ///
  /// When the tile starts expanding, this function is called with the value
  /// true. When the tile starts collapsing, this function is called with
  /// the value false.
  final ValueChanged<bool>? onExpansionChanged;

  /// The widgets that are displayed when the tile expands.
  ///
  /// Typically [ListTile] widgets.
  final List<Widget> children;

  /// The color to display behind the sublist when expanded.
  final Color? backgroundColor;

  /// A widget to display instead of a rotating arrow icon.
  final Widget? trailing;

  /// Specifies if the list tile is initially expanded (true) or collapsed (false, the default).
  final bool initiallyExpanded;

  @override
  _JDExpansionTileState createState() => _JDExpansionTileState();
}

/// _JDExpansionTileState - JDExpansionTile的状态类
///
/// 负责管理展开/收起动画和状态
class _JDExpansionTileState extends State<JDExpansionTile>
    with SingleTickerProviderStateMixin {
  // 动画曲线，使用easeIn效果
  static final Animatable<double> _easeInTween =
      CurveTween(curve: Curves.easeIn);

  // 用于图标旋转的补间动画，从0到0.5（对应0到90度旋转）
  static final Animatable<double> _halfTween =
      Tween<double>(begin: 0.0, end: 0.5);

  // 颜色补间动画，用于边框、标题、图标和背景色的变化
  final ColorTween _borderColorTween = ColorTween();
  final ColorTween _headerColorTween = ColorTween();
  final ColorTween _iconColorTween = ColorTween();
  final ColorTween _backgroundColorTween = ColorTween();

  // 动画控制器，负责控制所有动画
  late AnimationController _controller;

  // 图标旋转动画
  late Animation<double> _iconTurns;

  // 高度因子动画，控制展开/收起的高度变化
  late Animation<double> _heightFactor;

  // 图标颜色动画
  late Animation<Color?> _iconColor;

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: _kExpand, vsync: this);
    _heightFactor = _controller.drive(_easeInTween);
    _iconTurns = _controller.drive(_halfTween.chain(_easeInTween));
    // _borderColor = _controller.drive(_borderColorTween.chain(_easeOutTween));
    // _headerColor = _controller.drive(_headerColorTween.chain(_easeInTween));
    _iconColor = _controller.drive(_iconColorTween.chain(_easeInTween));
    // _backgroundColor = _controller.drive(_backgroundColorTween.chain(_easeOutTween));

    _isExpanded =
        PageStorage.of(context).readState(context) ?? widget.initiallyExpanded;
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
      PageStorage.of(context).writeState(context, _isExpanded);
    });
    if (widget.onExpansionChanged != null) {
      widget.onExpansionChanged!(_isExpanded);
    }
  }

  Widget _buildChildren(BuildContext context, Widget? child) {
//    final Color borderSideColor = _borderColor.value ?? Colors.transparent;
    // final Color borderSideColor = Color(0xffEEEEEE); //边框颜色
//    final Color titleColor = _headerColor.value;
    // final Color titleColor = Color(0xff333333);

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
              child: GestureDetector(
                onTap: _handleTap,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                    top: 6.5,
                    bottom: 6.5,
                    left: 14.5,
                    right: 5.5,
                  ),
                  child: Row(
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
    _borderColorTween.end = theme.dividerColor;
    _headerColorTween
      ..begin = theme.textTheme.titleMedium!.color
      ..end = theme.colorScheme.secondary;
//    _iconColorTween
//      ..begin = theme.unselectedWidgetColor
//      ..end = theme.accentColor;
    _iconColorTween
      ..begin = const Color(0xff333333)
      ..end = const Color(0xff999999);
    _backgroundColorTween.end = widget.backgroundColor;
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
