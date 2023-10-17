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

enum MrdNoticeColorType {
  orange, //普通用于展示
  red, //红色用于警告
} //大小类别分为大中小

enum MrdNoticeType {
  marquee, //横线跑马灯
  showMore, //查看更多
  normal, //普通的折行
} //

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

class MrdNotice extends StatelessWidget {
  final String tipContent; //内容
  final MrdNoticeColorType noticeColorType; //颜色类别
  final MrdNoticeType type; //类别
  final bool hasClose; //是否需要关闭
  final Widget? leading; //左边的内容，可加入图片
  final VoidCallback? gotoMore; //更多点击，
  final String? moreText; //查看更多字样替换 默认是'查看更多'
  const MrdNotice({
    Key? key,
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.hasClose = false,
    this.gotoMore,
    this.moreText,
    this.leading,
  })  : assert(
          (type == MrdNoticeType.showMore && gotoMore != null) || (type != MrdNoticeType.showMore),
          'type[MrdNoticeType.showMore] gotoMore不能为空',
        ),
        super(key: key);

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

///带有关闭的，需要有状态
class _MrdCloseWidget extends StatefulWidget {
  final String tipContent; //内容
  final MrdNoticeColorType noticeColorType; //颜色类别
  final MrdNoticeType type; //类别
  final Widget? leading; //左边的内容，可加入图片
  final VoidCallback? gotoMore; //更多点击，
  final String? moreText; //查看更多字样替换 默认是'查看更多'
  const _MrdCloseWidget({
    Key? key,
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.gotoMore,
    this.leading,
    this.moreText,
  }) : super(key: key);

  @override
  __MrdCloseWidgetState createState() => __MrdCloseWidgetState();
}

class __MrdCloseWidgetState extends State<_MrdCloseWidget> {
  bool _hasClosed = false;

  @override
  void initState() {
    super.initState();
    _hasClosed = false;
  }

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

///普通的没状态的
class _MrdNoticeWiget extends StatelessWidget {
  final String tipContent; //内容
  final MrdNoticeColorType noticeColorType; //颜色类别
  final MrdNoticeType type; //类别
  final bool hasClose; //是否需要关闭
  final VoidCallback? closeCallBack;
  final Widget? leading; //左边的内容，可加入图片
  final VoidCallback? gotoMore; //更多点击，
  final String? moreText; //显示更多
  const _MrdNoticeWiget({
    Key? key,
    required this.tipContent,
    this.type = MrdNoticeType.normal,
    this.noticeColorType = MrdNoticeColorType.orange,
    this.hasClose = false,
    this.leading,
    this.closeCallBack,
    this.moreText,
    this.gotoMore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isMarquee = type == MrdNoticeType.marquee;

    return Container(
      color: noticeColorType == MrdNoticeColorType.orange ? _orangeBgColor : _redBgColor,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
      width: isMarquee ? MediaQuery.of(context).size.width : null,
      height: isMarquee ? 40.w : null,
      child: isMarquee
          ? JpatMarquee(
              child: _contentRow(),
              paddingLeft: 100,
              duration: const Duration(seconds: 3),
              stepOffset: 230.0,
            )
          : _contentRow(),
    );
  }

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
                style: noticeColorType == MrdNoticeColorType.orange ? _orangeStyle : _redStyle,
              )
            : type == MrdNoticeType.showMore
                ? Expanded(
                    child: Text(
                      tipContent,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: noticeColorType == MrdNoticeColorType.orange ? _orangeStyle : _redStyle,
                    ),
                  )
                : Expanded(
                    child: Text(
                      tipContent,
                      style: noticeColorType == MrdNoticeColorType.orange ? _orangeStyle : _redStyle,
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
                        style: noticeColorType == MrdNoticeColorType.orange ? _orangeStyle : _redStyle,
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
