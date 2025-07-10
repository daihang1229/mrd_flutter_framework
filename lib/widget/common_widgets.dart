///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-08 13:32:33
/// FilePath: /mrd_flutter_framworks/lib/widget/common_widgets.dart
/// Description: 通用UI组件集合，提供标准化的AppBar和分割线等常用组件
///
part of '../mrd_flutter_framworks.dart';

/// 创建通用AppBar
///
/// 提供标准化的应用顶部导航栏，支持:
/// - 自定义标题
/// - 自定义返回按钮行为
/// - 自定义颜色和字体大小
/// - 添加底部组件
/// - 添加右侧操作按钮
///
/// 参数:
/// - title: 导航栏标题
/// - onBack: 返回按钮点击回调
/// - color: 标题文本颜色，默认为Colours.textBlack2
/// - appBarBottom: 导航栏底部组件
/// - bgColor: 导航栏背景颜色，默认为白色
/// - fontSize: 标题文本大小，默认为FontSize.font_ssp16
/// - centerTitle: 标题是否居中显示
/// - actions: 右侧操作按钮列表
///
/// 返回值:
/// - PreferredSizeWidget 可直接用于Scaffold的appBar参数
PreferredSizeWidget createCommonAppBar(
  String title, {
  VoidCallback? onBack,
  Color? color,
  PreferredSizeWidget? appBarBottom,
  Color bgColor = const Color(0xffffffff),
  double? fontSize,
  bool centerTitle = false,
  List<Widget> actions = const [],
}) {
  color ??= Colours.textBlack2;
  fontSize ??= FontSize.font_ssp16;
  return JpatAppbarWidgets.createJpatCommonAppBar(
    title,
    onBack: onBack,
    color: color,
    bgColor: bgColor,
    fontSize: fontSize,
    actions: actions,
    appBarBottom: appBarBottom,
  ) as PreferredSizeWidget;
}

/// 创建标题居中显示的通用AppBar
///
/// 提供标题居中的应用顶部导航栏，支持:
/// - 自定义标题和位置
/// - 自定义返回按钮图标和行为
/// - 自定义系统UI样式
/// - 自定义颜色和字体大小
/// - 添加底部组件
/// - 添加右侧操作按钮
///
/// 参数:
/// - title: 导航栏标题
/// - onBack: 返回按钮点击回调
/// - cor: 标题文本颜色，默认为Colours.textBlack2
/// - fontSize: 标题文本大小，默认为FontSize.font_ssp18
/// - centerTitle: 标题是否居中显示
/// - systemOverlayStyle: 系统UI样式，默认为SystemUiOverlayStyle.dark
/// - bgImage: 返回按钮图标路径
/// - bgImagePackage: 返回按钮图标所在包名
/// - bgColor: 导航栏背景颜色，默认为白色
/// - appBarBottom: 导航栏底部组件
/// - titleLeft: 标题左侧间距
/// - hasBackStr: 是否显示返回文字
/// - actions: 右侧操作按钮列表
///
/// 返回值:
/// - PreferredSizeWidget 可直接用于Scaffold的appBar参数
PreferredSizeWidget createCommonTitleCenterAppBar(String title,
    {VoidCallback? onBack,
    Color? cor,
    double? fontSize,
    bool centerTitle = false,
    SystemUiOverlayStyle systemOverlayStyle = SystemUiOverlayStyle.dark,
    String bgImage = 'resources/back_btn_icon.png',
    String bgImagePackage = 'individual_driver',
    Color? bgColor,
    PreferredSizeWidget? appBarBottom,
    double titleLeft = 0.0,
    bool hasBackStr = false, //是否有返回字
    List<Widget> actions = const []}) {
  cor ??= Colours.textBlack2;
  bgColor ??= Colors.white;
  fontSize ??= FontSize.font_ssp18;
  return JpatAppbarWidgets.jpatcreateCommonTitleCenterAppBar(
    title,
    onBack: onBack,
    color: cor,
    fontSize: fontSize,
    systemOverlayStyle: systemOverlayStyle,
    leftBackWidget: Image.asset(
      bgImage,
      package: bgImagePackage,
    ),
    bgColor: bgColor,
    titleLeft: titleLeft,
    actions: actions,
    appBarBottom: appBarBottom,
    hasBackStr: hasBackStr,
  ) as PreferredSizeWidget;
}

/// 创建自定义边距的分割线
///
/// 提供可自定义边距的水平分割线，支持:
/// - 自定义四周边距
/// - 固定高度为0.5像素
/// - 固定颜色为半透明黑色(0.15透明度)
/// - 宽度自适应父容器
///
/// 参数:
/// - left: 左侧边距，默认为0
/// - right: 右侧边距，默认为0
/// - top: 顶部边距，默认为0
/// - bottom: 底部边距，默认为0
///
/// 返回值:
/// - Widget 分割线组件
createDividerLine({
  double left = 0.0,
  double right = 0.0,
  double top = 0.0,
  double bottom = 0.0,
}) {
  return Container(
    margin: EdgeInsets.only(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
    ),
    height: 0.5,
    width: double.infinity,
    color: const Color.fromRGBO(0, 0, 0, 0.15),
  );
}
