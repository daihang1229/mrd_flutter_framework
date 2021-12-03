///
/// Author: liyanjun43@jd.com
/// Date: 2021-12-03 15:20:35
/// FilePath: /mrd_flutter_framworks/example/lib/test_notice_page.dart
/// Description: 测试通知栏的页面
///
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';

import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mrd_flutter_framworks/widget/mrd_notice.dart';

class TestNoticePage extends MrdBasePage {
  const TestNoticePage({queryParams, Key? key}) : super(params: queryParams, key: key);

  @override
  State<StatefulWidget> createState() => _TestNoticePageState();
}

class _TestNoticePageState extends MrdBasePageState<TestNoticePage, TestNoticePageVM> {
  @override
  Widget createBodyWidget(Widget? noUpdateWidget) {
    return Column(
      children: [
        const MrdNotice(
          tipContent: '普通文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
        ),
        _line(height: 1, color: Colors.blue),
        const MrdNotice(
          tipContent: '普通带有关闭文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          hasClose: true,
        ),
        _line(height: 1, color: Colors.blue),
        MrdNotice(
          tipContent: '普通带有左边图片文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          leading: JPatImage.loadImageFromFileOrResource(
            'resources/back_btn_icon.png',
            package: 'mrd_flutter_framworks',
            width: 15.w,
            height: 15.w,
          ),
        ),
        _line(height: 1, color: Colors.blue),
        MrdNotice(
          leading: JPatImage.loadImageFromFileOrResource(
            'resources/back_btn_icon.png',
            package: 'mrd_flutter_framworks',
            width: 15.w,
            height: 15.w,
          ),
          tipContent: '跑马灯文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          type: MrdNoticeType.marquee,
        ),
        _line(height: 1, color: Colors.blue),
        MrdNotice(
          tipContent: '查看更多描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          type: MrdNoticeType.showMore,
          gotoMore: () {
            logI('按钮显示');
          },
        ),
        _line(height: 2, color: Colors.purple),
        const MrdNotice(
          tipContent: '警告文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          noticeColorType: MrdNoticeColorType.red,
        ),
        _line(height: 1, color: Colors.blue),
        MrdNotice(
          tipContent: '查看更多描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          type: MrdNoticeType.showMore,
          noticeColorType: MrdNoticeColorType.red,
          gotoMore: () {
            logI('按钮显示');
          },
        ),
        _line(height: 1, color: Colors.blue),
        const MrdNotice(
          tipContent: '普通带有关闭文字描述文字描述文字描述文字描述244文字描述文字描述文字描述',
          noticeColorType: MrdNoticeColorType.red,
          hasClose: true,
        ),
      ],
    );
  }

  Widget _line({double height = 1, Color color = Colors.redAccent}) {
    return Container(
      height: height,
      margin: EdgeInsets.only(bottom: 4.w),
      color: color,
    );
  }

  @override
  String getTitle() {
    return '京驿通知样例';
  }

  @override
  TestNoticePageVM initModel() {
    // TODO: implement initModel
    return TestNoticePageVM();
  }
}

class TestNoticePageVM extends JpatBaseStateModel {}
