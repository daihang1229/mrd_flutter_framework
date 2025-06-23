import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jpat_marquee/jpat_marquee.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-12-03 13:52:37
/// FilePath: /mrd_flutter_framworks/lib/widget/mrd_notice.dart
/// Description: 京驿的顶部通知栏
///

/// 通知栏颜色类型枚举
///
/// 定义通知栏的不同颜色样式
enum MrdNoticeColorType {
  /// 橙色样式
  ///
  /// 背景色: #FFF4DA
  /// 文字颜色: #FA7B14
  /// 用于普通信息展示
  orange,

  /// 红色样式
  ///
  /// 背景色: #FFEEEC
  /// 文字颜色: #FF483D
  /// 用于警告或重要信息展示
  red,
}

/// 通知栏类型枚举
///
/// 定义通知栏的不同展示方式
enum MrdNoticeType {
  /// 跑马灯效果
  ///
  /// 文字内容会水平滚动展示
  /// 适合长文本内容
  marquee,

  /// 查看更多样式
  ///
  /// 文字内容后带有"查看更多"按钮
  /// 适合有详情页的通知
  showMore,

  /// 普通样式
  ///
  /// 文字内容会自动折行
  /// 适合短文本内容
  normal,
}

const _orangeBgColor = Color(0xffFFF4DA);
const _redBgColor = Color(0xffffeeec);
const _orangeStyle = TextStyle(
  color: Color(0xFFFA7B14),
  fontSize: 15,
);

const _redStyle = TextStyle(
  color: Color(0xFFFF483D),
  fontSize: 15,
);

/// MrdNotice - 通知栏组件
///
/// 提供多种样式和类型的通知栏实现，支持:
/// - 多种预设颜色(橙色、红色)
/// - 多种展示方式(普通、跑马灯、查看更多)
/// - 自定义图标和关闭按钮
/// - 点击查看更多功能
///
/// 使用场景:
/// - 页面顶部的通知提醒
/// - 重要信息展示
/// - 活动公告展示
class MrdNotice extends StatelessWidget {
  /// 通知内容文本
  final String tipContent;

  /// 通知栏颜色类型
  ///
  /// 决定通知栏的背景色和文字颜色
  /// 默认为MrdNoticeColorType.orange
  final MrdNoticeColorType noticeColorType;

  /// 通知栏类型
  ///
  /// 决定通知栏的展示方式
  /// 默认为MrdNoticeType.normal
  final MrdNoticeType type;

  /// 是否显示关闭按钮
  ///
  /// true: 显示关闭按钮，点击可关闭通知栏
  /// false: 不显示关闭按钮
  /// 默认为false
  final bool hasClose;

  /// 左侧图标组件
  ///
  /// 可以在通知内容前添加自定义图标
  final Widget? leading;

  /// 查看更多点击回调
  ///
  /// 当type为MrdNoticeType.showMore时必须提供
  final VoidCallback? gotoMore;

  /// 查看更多文本
  ///
  /// 自定义"查看更多"的文本内容
  /// 默认为"查看更多"
  final String? moreText;
  const MrdNotice({
    super.key,
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.hasClose = false,
    this.gotoMore,
    this.moreText,
    this.leading,
  }) : assert(
          (type == MrdNoticeType.showMore && gotoMore != null) ||
              (type != MrdNoticeType.showMore),
          'type[MrdNoticeType.showMore] gotoMore不能为空',
        );

  /// 构建通知栏组件
  ///
  /// 根据hasClose属性决定是否创建带关闭按钮的通知栏
  /// 如果hasClose为false，则创建普通通知栏(_MrdNoticeWiget)
  /// 如果hasClose为true，则创建带关闭按钮的通知栏(_MrdCloseWidget)
  @override
  Widget build(BuildContext context) {
    if (hasClose == false) {
      return _MrdNoticeWiget(
        tipContent: tipContent,
        type: type,
        noticeColorType: noticeColorType,
        leading: leading,
        hasClose: false,
        gotoMore: gotoMore,
        moreText: moreText,
      );
    }
    return _MrdCloseWidget(
      tipContent: tipContent,
      type: type,
      noticeColorType: noticeColorType,
      leading: leading,
      gotoMore: gotoMore,
      moreText: moreText,
    );
  }
}

/// _MrdCloseWidget - 带关闭按钮的通知栏组件
///
/// 内部使用的带状态的通知栏组件，支持关闭功能
/// 点击关闭按钮后会隐藏通知栏
class _MrdCloseWidget extends StatefulWidget {
  /// 通知内容文本
  final String tipContent;

  /// 通知栏颜色类型
  ///
  /// 决定通知栏的背景色和文字颜色
  /// 默认为MrdNoticeColorType.orange
  final MrdNoticeColorType noticeColorType;

  /// 通知栏类型
  ///
  /// 决定通知栏的展示方式
  /// 默认为MrdNoticeType.normal
  final MrdNoticeType type;

  /// 左侧图标组件
  ///
  /// 可以在通知内容前添加自定义图标
  final Widget? leading;

  /// 查看更多点击回调
  final VoidCallback? gotoMore;

  /// 查看更多文本
  ///
  /// 自定义"查看更多"的文本内容
  /// 默认为"查看更多"
  final String? moreText;

  /// 带关闭按钮的通知栏构造函数
  ///
  /// 创建一个带关闭按钮的通知栏组件
  ///
  /// 参数:
  /// - tipContent: 通知内容文本
  /// - type: 通知栏类型，默认为MrdNoticeType.normal
  /// - noticeColorType: 通知栏颜色类型，默认为MrdNoticeColorType.orange
  /// - gotoMore: 查看更多点击回调
  /// - leading: 左侧图标组件
  /// - moreText: 查看更多文本
  const _MrdCloseWidget({
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.gotoMore,
    this.leading,
    this.moreText,
  });

  @override
  __MrdCloseWidgetState createState() => __MrdCloseWidgetState();
}

/// 带关闭按钮的通知栏状态类
///
/// 管理通知栏的关闭状态
class __MrdCloseWidgetState extends State<_MrdCloseWidget> {
  /// 通知栏是否已关闭
  ///
  /// true: 通知栏已关闭，不显示
  /// false: 通知栏未关闭，正常显示
  bool _hasClosed = false;

  /// 初始化状态
  ///
  /// 设置通知栏初始状态为未关闭
  @override
  void initState() {
    super.initState();
    _hasClosed = false;
  }

  /// 构建带关闭按钮的通知栏
  ///
  /// 如果通知栏已关闭，则返回空组件
  /// 否则返回带关闭按钮的通知栏组件
  @override
  Widget build(BuildContext context) {
    if (_hasClosed) return const SizedBox.shrink();
    return _MrdNoticeWiget(
      tipContent: widget.tipContent,
      type: widget.type,
      noticeColorType: widget.noticeColorType,
      leading: widget.leading,
      hasClose: true,
      gotoMore: widget.gotoMore,
      moreText: widget.moreText,
      closeCallBack: () {
        setState(() {
          _hasClosed = true;
        });
      },
    );
  }
}

/// _MrdNoticeWiget - 基础通知栏组件
///
/// 内部使用的无状态通知栏组件，是所有通知栏的基础实现
/// 支持多种展示方式和样式
class _MrdNoticeWiget extends StatelessWidget {
  /// 通知内容文本
  final String tipContent;

  /// 通知栏颜色类型
  ///
  /// 决定通知栏的背景色和文字颜色
  /// 默认为MrdNoticeColorType.orange
  final MrdNoticeColorType noticeColorType;

  /// 通知栏类型
  ///
  /// 决定通知栏的展示方式
  /// 默认为MrdNoticeType.normal
  final MrdNoticeType type;

  /// 是否显示关闭按钮
  ///
  /// true: 显示关闭按钮
  /// false: 不显示关闭按钮
  /// 默认为false
  final bool hasClose;

  /// 关闭按钮点击回调
  ///
  /// 点击关闭按钮时触发
  final VoidCallback? closeCallBack;

  /// 左侧图标组件
  ///
  /// 可以在通知内容前添加自定义图标
  final Widget? leading;

  /// 查看更多点击回调
  ///
  /// 当type为MrdNoticeType.showMore时使用
  final VoidCallback? gotoMore;

  /// 查看更多文本
  ///
  /// 自定义"查看更多"的文本内容
  /// 默认为"查看更多"
  final String? moreText;

  /// 基础通知栏构造函数
  ///
  /// 创建一个基础通知栏组件
  ///
  /// 参数:
  /// - tipContent: 通知内容文本
  /// - type: 通知栏类型，默认为MrdNoticeType.normal
  /// - noticeColorType: 通知栏颜色类型，默认为MrdNoticeColorType.orange
  /// - hasClose: 是否显示关闭按钮，默认为false
  /// - leading: 左侧图标组件
  /// - closeCallBack: 关闭按钮点击回调
  /// - moreText: 查看更多文本
  /// - gotoMore: 查看更多点击回调
  const _MrdNoticeWiget({
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.hasClose = false,
    this.leading,
    this.closeCallBack,
    this.moreText,
    this.gotoMore,
  });

  /// 构建基础通知栏组件
  ///
  /// 根据type属性决定通知栏的展示方式:
  /// - marquee: 跑马灯效果，文字内容会水平滚动展示
  /// - normal/showMore: 普通展示，文字内容会自动折行或显示查看更多按钮
  @override
  Widget build(BuildContext context) {
    bool isMarquee = type == MrdNoticeType.marquee;

    return Container(
      color: noticeColorType == MrdNoticeColorType.orange
          ? _orangeBgColor
          : _redBgColor,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
      width: isMarquee ? MediaQuery.of(context).size.width : null,
      height: isMarquee ? 40.w : null,
      child: isMarquee
          ? JpatMarquee(
              paddingLeft: 100,
              duration: const Duration(seconds: 3),
              stepOffset: 230.0,
              child: _contentRow(),
            )
          : _contentRow(),
    );
  }

  /// 创建通知栏内容行
  ///
  /// 根据不同的通知栏类型和配置，创建对应的内容布局:
  /// - 左侧可选图标
  /// - 中间文本内容(根据type属性有不同的展示方式)
  /// - 右侧可选的"查看更多"按钮或关闭按钮
  Widget _contentRow() {
    return Row(
      children: <Widget>[
        leading != null
            ? Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: leading,
              )
            : const SizedBox.shrink(),
        type == MrdNoticeType.marquee
            ? Text(
                tipContent,
                style: noticeColorType == MrdNoticeColorType.orange
                    ? _orangeStyle
                    : _redStyle,
              )
            : type == MrdNoticeType.showMore
                ? Expanded(
                    child: Text(
                      tipContent,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: noticeColorType == MrdNoticeColorType.orange
                          ? _orangeStyle
                          : _redStyle,
                    ),
                  )
                : Expanded(
                    child: Text(
                      tipContent,
                      style: noticeColorType == MrdNoticeColorType.orange
                          ? _orangeStyle
                          : _redStyle,
                    ),
                  ),
        type == MrdNoticeType.showMore
            ? GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (gotoMore != null) {
                    gotoMore!();
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w),
                  child: Row(
                    children: [
                      Text(
                        moreText ?? '查看更多',
                        overflow: TextOverflow.ellipsis,
                        style: noticeColorType == MrdNoticeColorType.orange
                            ? _orangeStyle
                            : _redStyle,
                      ),
                      JPatImage.loadImageFromFileOrResource(
                        noticeColorType == MrdNoticeColorType.orange
                            ? 'resources/orangeArrow.png'
                            : 'resources/redArrow.png',
                        package: 'mrd_flutter_framworks',
                        width: 15.w,
                        height: 15.w,
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink(),
        hasClose
            ? GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (closeCallBack != null) {
                    closeCallBack!();
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w),
                  child: JPatImage.loadImageFromFileOrResource(
                    noticeColorType == MrdNoticeColorType.orange
                        ? 'resources/orangeClose.png'
                        : 'resources/redClose.png',
                    package: 'mrd_flutter_framworks',
                    width: 15.w,
                    height: 15.w,
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
