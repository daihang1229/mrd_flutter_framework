import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';
import 'package:jpat_flutter_state_manage/jpat_flutter_state_manage.dart';
import 'package:mrd_flutter_framworks/widget/mrd_button.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-11-24 14:47:52
/// FilePath: /mrd_flutter_framworks/example/lib/test_button_page.dart
/// Description: 按钮页面
///

class TestButtonPage extends MrdBasePage {
  const TestButtonPage({queryParams, Key? key}) : super(params: queryParams, key: key);

  @override
  State<StatefulWidget> createState() => _TestButtonPageState();
}

class _TestButtonPageState extends MrdBasePageState<TestButtonPage, TestButtonPageVM> {
  @override
  Widget createBodyWidget(Widget? noUpdateWidget) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            _buttonListByTypeAndName(name: '主要', buttonType: MrdButtonType.primaryType),
            _line(height: 2, color: Colors.blue),
            _buttonListByTypeAndName(name: '次要', buttonType: MrdButtonType.secondaryType),
            _line(height: 2, color: Colors.blue),
            _buttonListByTypeAndName(name: '辅助', buttonType: MrdButtonType.assistType),
          ],
        ),
      ),
    );
  }

  Column _buttonListByTypeAndName({
    required String name,
    required MrdButtonType buttonType,
  }) {
    return Column(
      children: [
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮大号',
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              title: name,
              buttonType: buttonType,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮大号不可用',
              enable: false,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        _line(),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮中号',
              sizeType: MrdButtonSizeType.sizeMid,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              title: '中号',
              buttonType: buttonType,
              sizeType: MrdButtonSizeType.sizeMid,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮中号不可用',
              enable: false,
              sizeType: MrdButtonSizeType.sizeMid,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        _line(),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮小号',
              sizeType: MrdButtonSizeType.sizeSmall,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '小号',
              sizeType: MrdButtonSizeType.sizeSmall,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              title: '$name按钮小号不可用',
              enable: false,
              sizeType: MrdButtonSizeType.sizeSmall,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
      ],
    );
  }

  Column getRow({required MrdButton button}) {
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
  TestButtonPageVM initModel() {
    return TestButtonPageVM();
  }
}

class TestButtonPageVM extends JpatBaseStateModel {}
