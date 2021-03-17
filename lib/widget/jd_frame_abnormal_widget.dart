part of jd.mrd_flutter_frameworks;

class JdFrameAbnormalWidget extends StatelessWidget {
  final OnTapHandler onTapHandler;
  final String text;
  final String buttonText;
  final String imagePath;
  final String imagePackage;
  final double topPadding;

  const JdFrameAbnormalWidget(
      {this.onTapHandler,
      this.text = '暂无数据',
      this.buttonText,
      this.imagePath,
      this.imagePackage = 'mrd_flutter_framworks',
      this.topPadding = 0});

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
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            Widget _widget = Container();
            switch (index) {
              case 0:
                _widget = StringUtils.checkStringEmpty(imagePath).isEmpty
                    ? Container()
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        height: 200.0,
                        child: Image.asset(
                          StringUtils.checkStringEmpty(imagePath),
                          package: imagePackage,
                          height: 200.0,
                        ),
                      );
                break;
              case 1:
                _widget = StringUtils.checkStringEmpty(text).isEmpty
                    ? Container()
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.only(left: 20.0, right: 20.0),
                        alignment: Alignment.topCenter,
                        child: Text(
                            text == null
                                ? '接口返回异常'
                                : StringUtils.checkStringEmpty(text),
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
                        child: TextButton(
                          textContent: StringUtils.checkStringEmpty(buttonText),
                          onTapHandler: onTapHandler,
                        ),
                        margin: EdgeInsets.only(
                            top: 15.0, left: 130.0, right: 130.0),
                        padding: EdgeInsets.only(bottom: 2.0),
                      );
                break;
            }
            return _widget;
          }),
    );
  }
}
