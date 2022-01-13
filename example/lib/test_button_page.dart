import 'package:flutter/cupertino.dart';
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
    return SafeArea(
        bottom: true,
        child: Column(
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: Column(
                children: [
                  _buttonListByTypeAndName(name: '主要', buttonType: MrdButtonType.primaryType),
                  _line(height: 2, color: Colors.blue),
                  _buttonListByTypeAndName(name: '次要', buttonType: MrdButtonType.secondaryType),
                  _line(height: 2, color: Colors.blue),
                  _buttonListByTypeAndName(name: '辅助', buttonType: MrdButtonType.assistType),
                  _line(height: 2, color: Colors.blue),
                  MrdButton(
                      mtaPageName: '测试页面',
                      mtaKey: 'diy按钮',
                      buttonType: MrdButtonType.diyType,
                      diyButton: Container(
                        color: Colors.red,
                        width: 26.w,
                        height: 26.w,
                      ),
                      onTap: () {
                        logI('按钮显示');
                      }),
                  _line(height: 2, color: Colors.blue),
                  MrdBottomButton(
                    isAbsorbBottom: false,
                    buttonList: [
                      MrdBottomButtonModel(
                        mtaKey: '测试底部',
                        mtaPageName: '测试页面',
                        title: '非吸底部',
                        onTap: () {
                          logI('底部按钮点击');
                        },
                      ),
                    ],
                  ),
                  _line(height: 2, color: Colors.blue),
                  getRow(
                    button: MrdCardButton(
                        mtaPageName: '卡片按钮主色',
                        mtaKey: '测试按钮',
                        title: '卡片按钮主色',
                        onTap: () {
                          logI('点击');
                        }),
                  ),
                  getRow(
                    button: MrdCardButton(
                        mtaPageName: '卡片按钮橙色色',
                        cardButtonType: MrdCardButtonType.primaryOrangeType,
                        mtaKey: '测试按钮',
                        title: '片按钮橙色',
                        onTap: () {
                          logI('点击');
                        }),
                  ),
                  getRow(
                    button: MrdCardButton(
                        mtaPageName: '卡片按钮主色',
                        cardButtonType: MrdCardButtonType.assistType,
                        mtaKey: '测试按钮',
                        title: '卡片按钮辅助色',
                        onTap: () {
                          logI('点击');
                        }),
                  ),
                ],
              ),
            )),
            Column(
              children: [
                _oneBottomBtn(),
                _towBottomBtn(),
                _oneImageAndButton(),
                _towImageAndButton(),
                _towImageAndTwoButton(),
              ],
            ),
          ],
        ));
  }

  Widget _oneBottomBtn() {
    return Container(
      color: Colors.blue,
      child: MrdBottomButton(
        isAbsorbBottom: true,
        needFollowLargeFont: false,
        buttonList: [
          MrdBottomButtonModel(
            mtaKey: '测试底部',
            mtaPageName: '测试页面',
            title: '底部',
            onTap: () {
              logI('底部按钮点击');
            },
          ),
        ],
      ),
    );
  }

  Widget _towBottomBtn() {
    return MrdBottomButton(
      isAbsorbBottom: true,
      buttonType: MrdBottomButtonType.twoButton,
      buttonList: [
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.assistType,
          title: '取消',
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部',
          mtaPageName: '测试页面',
          title: '确定',
          onTap: () {
            logI('底部按钮点击');
          },
        ),
      ],
    );
  }

  Widget _oneImageAndButton() {
    return MrdBottomButton(
      isAbsorbBottom: true,
      buttonType: MrdBottomButtonType.oneImageAndButton,
      buttonList: [
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.diyType,
          diyButton: Container(
            color: Colors.red,
            width: 26.w,
            height: 26.w,
          ),
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部',
          mtaPageName: '测试页面',
          title: '确定',
          onTap: () {
            logI('底部按钮点击');
          },
        ),
      ],
    );
  }

  Widget _towImageAndButton() {
    return MrdBottomButton(
      isAbsorbBottom: true,
      buttonType: MrdBottomButtonType.twoImageAndButton,
      buttonList: [
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.diyType,
          diyButton: Container(
            color: Colors.red,
            width: 22.w,
            height: 22.w,
          ),
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.diyType,
          diyButton: Container(
            color: Colors.red,
            width: 22.w,
            height: 22.w,
          ),
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部',
          mtaPageName: '测试页面',
          title: '确定',
          onTap: () {
            logI('底部按钮点击');
          },
        ),
      ],
    );
  }

  Widget _towImageAndTwoButton() {
    return MrdBottomButton(
      isAbsorbBottom: true,
      buttonType: MrdBottomButtonType.twoImageAndTwoButton,
      buttonList: [
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.diyType,
          diyButton: Container(
            color: Colors.red,
            width: 22.w,
            height: 22.w,
          ),
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部左边',
          mtaPageName: '测试页面',
          buttonType: MrdButtonType.diyType,
          diyButton: Container(
            color: Colors.red,
            width: 22.w,
            height: 22.w,
          ),
          onTap: () {
            logI('取消底部点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部',
          mtaPageName: '测试页面',
          title: '拒收',
          onTap: () {
            logI('底部按钮点击');
          },
        ),
        MrdBottomButtonModel(
          mtaKey: '测试底部',
          mtaPageName: '测试页面',
          title: '妥投',
          onTap: () {
            logI('底部按钮点击');
          },
        ),
      ],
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
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
              buttonType: buttonType,
              title: '$name按钮大号',
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              mtaPageName: '测试页面',
              needFollowLargeFont: true,
              mtaKey: '测试按钮',
              title: name,
              buttonType: buttonType,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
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
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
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
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
              buttonType: buttonType,
              sizeType: MrdButtonSizeType.sizeMid,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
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
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
              title: '$name按钮小号',
              sizeType: MrdButtonSizeType.sizeSmall,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
              title: '小号',
              sizeType: MrdButtonSizeType.sizeSmall,
              onTap: () {
                logI('$name按钮显示');
              }),
        ),
        getRow(
          button: MrdButton(
              buttonType: buttonType,
              mtaPageName: '测试页面',
              mtaKey: '测试按钮',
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
  TestButtonPageVM initModel() {
    return TestButtonPageVM();
  }
}

class TestButtonPageVM extends JpatBaseStateModel {}
