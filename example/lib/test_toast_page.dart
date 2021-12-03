import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/widget/mrd_button.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mrd_flutter_framworks/widget/mrd_bottom_button.dart';
import 'package:mrd_flutter_framworks/widget/mrd_card_button.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-12-02 14:05:07
/// FilePath: /mrd_flutter_framworks/example/lib/test_toast_page.dart
/// Description: 请提示的实力也没
///
///

class TestToastPage extends MrdBasePage {
  const TestToastPage({queryParams, Key? key}) : super(params: queryParams, key: key);

  @override
  State<StatefulWidget> createState() => _TestToastPageState();
}

class _TestToastPageState extends MrdBasePageState<TestToastPage, TestToastPageVM> {
  // String _platformVersion = 'Unknown';
  late JDBaseFrame jdBaseFrame;
  final GlobalKey globleKey0 = GlobalKey(debugLabel: 'globleKey0'); //listview的key
  final GlobalKey globleKey1 = GlobalKey(debugLabel: 'globleKey1'); //listview的key
  @override
  void initState() {
    super.initState();
    jdBaseFrame = new JDBaseFrame(this, () {});
    // jdBaseFrame.showLoadingTranslucenceWidget();
    jdBaseFrame.showContentWidget();
  }

  @override
  Widget createBodyWidget(Widget? noUpdateWidget) {
    return jdBaseFrame.buidStateWidget(SingleChildScrollView(
      child: Column(
        children: [
          _buttonListByTypeAndName(
              name: '三角提示',
              key: globleKey0,
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openFloatToast(
                  widgetKey: globleKey0,
                  fromContext: context,
                  content: '我是正文我是正文我是正文我是正文最多支持两行样式',
                );
              },
              needLine: true),
          _buttonListByTypeAndName(
              name: '普通提示',
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openToast('复制成功');
              },
              needLine: false),
          _line(height: 2, color: Colors.blue),
          _buttonListByTypeAndName(
              name: '成功icon提示',
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openIconToast(
                  toastType: IconToastType.success,
                  content: '支付成拉哈哈',
                );
              }),
          _buttonListByTypeAndName(
              name: '失败icon提示',
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openIconToast(
                  toastType: IconToastType.failure,
                  content: '支付失败',
                );
              }),
          _buttonListByTypeAndName(
              name: '警告icon提示',
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openIconToast(
                  toastType: IconToastType.warn,
                  content: '警告',
                );
              },
              needLine: false),
          _line(height: 2, color: Colors.blue),
          _buttonListByTypeAndName(
              name: 'loading打开',
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openLoadingToast();
                Future.delayed(const Duration(seconds: 2), () {
                  ToastUtils.cloaseLoading();
                });
              },
              needLine: false),
          _line(height: 2, color: Colors.blue),
          _buttonListByTypeAndName(
              name: '三角有关闭提示',
              key: globleKey1,
              buttonType: MrdButtonType.primaryType,
              onTap: () {
                ToastUtils.openFloatToast(
                  widgetKey: globleKey1,
                  type: FloatToastType.hasClose,
                  fromContext: context,
                  content: '我是正文我是正文我是正文我是正文最多支持两行样式',
                );
              },
              needLine: false),
        ],
      ),
    ));
  }

  Column _buttonListByTypeAndName({
    required String name,
    required MrdButtonType buttonType,
    required Function() onTap,
    bool needLine = true,
    Key? key,
  }) {
    return Column(
      children: [
        getRow(
          button: MrdButton(
            key: key,
            mtaPageName: '测试页面',
            mtaKey: '测试按钮',
            buttonType: buttonType,
            title: name,
            onTap: onTap,
          ),
        ),
        needLine ? _line() : const SizedBox.shrink(),
      ],
    );
  }

  Column getRow({required Widget button}) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: SizedBox.shrink()),
            button,
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
        SizedBox(
          height: 4.w,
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
    return '京驿按钮样例';
  }

  @override
  TestToastPageVM initModel() {
    return TestToastPageVM();
  }
}

class TestToastPageVM extends JpatBaseStateModel {}
