part of jd.mrd_flutter_frameworks;

///通用appBar
createCommonAppBar(String title, 
{VoidCallback onBack, Color color,
 Color bgColor = const Color(0xffffffff),
 double fontSize, bool centerTitle = false, List<Widget> actions = const []}) {
  if (color == null) {
    color = Colours.text_ff404040;
  }
  if (fontSize == null) {
    fontSize = FontSize.font_ssp16;
  }

  return AppBar(
    automaticallyImplyLeading: false,
    actions: actions,
    brightness: Brightness.light,
    titleSpacing: 0,
    elevation: 0.0,
    title: Builder(builder: (context) {
      return InkWell(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.only(left: 5.w, right: 5.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Image.asset(
                  'resources/back_btn_icon.png',
                  package: 'mrd_flutter_framworks',
                  alignment: Alignment.centerLeft,
                ),
                SizedBox(
                  width: 3.w,
                ),
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: fontSize,
                  ),
                )
              ],
            ),
          ),
          onTap: onBack ?? () => Navigator.of(context).pop());
    }),
    centerTitle: centerTitle,
    backgroundColor: bgColor,
  );
}

///通用title居中显示的appBar
Widget createCommonTitleCenterAppBar(String title,
    {VoidCallback onBack,
    Color cor,
    double fontSize,
    bool centerTitle = false,
    Brightness brightness = Brightness.light,
    String bgImage = 'resources/back_btn_icon.png',
    String  bgImagePackage = 'individual_driver',
    Color bgColor,
    double titleLeft = 0.0,
    List<Widget> actions = const []}) {
  if (cor == null) {
    cor = Colours.text_ff404040;
  }
  if (bgColor == null) {
    bgColor = Colors.white;
  }
  if (fontSize == null) {
    fontSize = FontSize.font_ssp18;
  }

    return AppBar(
      elevation: 0.0,
      // actions: actions,
      titleSpacing: 0.0,
      title: Builder(builder: (context) {
        return Container(
          child: Stack(
            children: <Widget>[
               Positioned(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  // color: Colors.red,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: new TextStyle(
                      fontSize: fontSize,
                      color: cor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onBack ?? () => Navigator.of(context).pop(),
                    child: Container(
                      // height: double.infinity,
                      alignment: Alignment.center,
                      padding: EdgeInsets.only(left: 7.7.w),
                      child: Row(
                        children: <Widget>[
                          Image.asset(
                            bgImage,
                            package: bgImagePackage,
                          ),
                          Text(
                            '返回',
                            style: TextStyle(
                              fontSize: fontSize,
                              color: cor,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Row(children: actions,),
                ],
              ),
             
            ],
          ),
        );
      }),
      brightness: brightness,
      backgroundColor: bgColor,
      automaticallyImplyLeading: false,
      centerTitle: true,
    );

  // if (actions.length > 0) {
  //   return AppBar(
  //     elevation: 0.0,
  //     actions: actions,
  //     title: Builder(builder: (context) {
  //       return Row(
  //         mainAxisAlignment: MainAxisAlignment.start,
  //         crossAxisAlignment: CrossAxisAlignment.center,
  //         children: <Widget>[
  //           GestureDetector(
  //             behavior: HitTestBehavior.opaque,
  //             onTap: onBack ?? () => Navigator.of(context).pop(),
  //             child: Container(
  //               // height: double.infinity,
  //               alignment: Alignment.center,
  //               padding: EdgeInsets.only(left: 7.7.w),
  //               child: Row(
  //                 children: <Widget>[
  //                   Image.asset(
  //                     bgImage,
  //                     package: 'individual_driver',
  //                   ),
  //                   Text(
  //                     '返回',
  //                     style: TextStyle(
  //                       fontSize: fontSize,
  //                       color: cor,
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           ),
  //           Expanded(
  //             child: Padding(
  //               padding: EdgeInsets.only(left: titleLeft),
  //               child: Text(
  //                 title,
  //                 style: TextStyle(
  //                   fontSize: fontSize,
  //                   color: cor,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //                 textAlign: TextAlign.center,
  //               ),
  //             ),
  //           )
  //         ],
  //       );
  //     }),
  //     titleSpacing: 0.0,
  //     brightness: brightness,
  //     backgroundColor: bgColor,
  //     automaticallyImplyLeading: false,
  //     centerTitle: true,
  //   );
  // }
  // return AppBar(
  //   elevation: 0.0,
  //   actions: actions,
  //   titleSpacing: 0.0,
  //   title: Builder(builder: (context) {
  //     return Container(
  //       child: Stack(
  //         children: <Widget>[
  //           GestureDetector(
  //             behavior: HitTestBehavior.opaque,
  //             onTap: onBack ?? () => Navigator.of(context).pop(),
  //             child: Container(
  //               // height: double.infinity,
  //               alignment: Alignment.center,
  //               padding: EdgeInsets.only(left: 7.7.w),
  //               child: Row(
  //                 children: <Widget>[
  //                   Image.asset(
  //                     bgImage,
  //                     package: 'individual_driver',
  //                   ),
  //                   Text(
  //                     '返回',
  //                     style: TextStyle(
  //                       fontSize: fontSize,
  //                       color: cor,
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           ),
  //           Positioned(
  //             child: Center(
  //               child: Text(
  //                 title,
  //                 style: new TextStyle(
  //                   fontSize: fontSize,
  //                   color: cor,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //               ),
  //             ),
  //           )
  //         ],
  //       ),
  //     );
  //   }),
  //   brightness: brightness,
  //   backgroundColor: bgColor,
  //   automaticallyImplyLeading: false,
  //   centerTitle: true,
  // );
}

///分割线
createDividerLine({
  double left = 0.0,
  double right = 0.0,
  double top = 0.0,
  double bottom = 0.0,
}) {
  return new Container(
    margin: EdgeInsets.only(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
    ),
    height: 0.5,
    width: double.infinity,
    color: Color.fromRGBO(0, 0, 0, 0.15),
  );
}
