///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/widget/jd_frame_abnormal_widget.dart
/// Description: 异常状态显示组件，用于展示无数据、错误等状态的UI
///
part of '../mrd_flutter_framworks.dart';

/// JdFrameAbnormalWidget - 异常状态显示组件
///
/// 用于展示应用中的异常状态，如无数据、网络错误等
/// 支持自定义图片、文本和按钮，以及点击事件处理
///
/// 核心功能:
/// - 显示自定义图片
/// - 显示自定义提示文本
/// - 显示可点击的按钮
/// - 处理按钮点击事件
///
/// 使用场景:
/// - 页面无数据状态展示
/// - 网络错误状态展示
/// - 自定义异常状态展示
class JdFrameAbnormalWidget extends StatelessWidget {
  /// 点击事件处理器
  final OnTapHandler? onTapHandler;

  /// 提示文本
  final String text;

  /// 按钮文本
  final String buttonText;

  /// 图片路径
  final String? imagePath;

  /// 图片所在包名
  final String imagePackage;

  /// 顶部内边距
  final double topPadding;

  /// 构造函数
  ///
  /// 创建一个异常状态显示组件
  ///
  /// 参数:
  /// - key: 组件标识符
  /// - onTapHandler: 点击事件处理器
  /// - text: 提示文本，默认为"暂无数据"
  /// - buttonText: 按钮文本，默认为空字符串
  /// - imagePath: 图片路径
  /// - imagePackage: 图片所在包名，默认为"mrd_flutter_framworks"
  /// - topPadding: 顶部内边距，默认为0
  const JdFrameAbnormalWidget(
      {super.key,
      this.onTapHandler,
      this.text = '暂无数据',
      this.buttonText = '',
      this.imagePath,
      this.imagePackage = 'mrd_flutter_framworks',
      this.topPadding = 0});

  /// 构建异常状态UI
  ///
  /// 创建一个包含图片、文本和按钮的垂直布局
  /// 根据提供的参数决定是否显示图片和按钮
  ///
  /// 参数:
  /// - context: 构建上下文
  ///
  /// 返回值:
  /// - Widget 构建的异常状态UI组件
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: Size.fromWidth(375));
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.white,
      alignment: Alignment.center,
      padding: EdgeInsets.only(top: topPadding),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            Widget _widget = Container();
            switch (index) {
              case 0:
                _widget = imagePath.getNotNull.isEmpty
                    ? Container()
                    : SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 200.0.w,
                        child: Image.asset(
                          imagePath.getNotNull,
                          package: imagePackage,
                          height: 200.0.w,
                        ),
                      );
                break;
              case 1:
                _widget = StringUtils.checkStringEmpty(text).isEmpty
                    ? Container()
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.only(left: 20.0.w, right: 20.0.w),
                        alignment: Alignment.topCenter,
                        child: Text(StringUtils.checkStringEmpty(text),
                            style: TextStyle(
                              fontSize: FontSize.font_ssp12,
                              color: Colors.black45,
                            )),
                      );
                break;
              case 2:
                _widget = StringUtils.checkStringEmpty(buttonText).isEmpty
                    ? Container()
                    : Container(
                        child: MRDTextButton(
                          textContent: StringUtils.checkStringEmpty(buttonText),
                          onTapHandler: onTapHandler,
                        ),
                        margin: EdgeInsets.only(
                            top: 15.0.w, left: 130.0.w, right: 130.0.w),
                        padding: EdgeInsets.only(bottom: 2.0.w),
                      );
                break;
            }
            return _widget;
          }),
    );
  }
}
