import 'package:flutter/material.dart';

import '../../mrd_flutter_framworks.dart';

///
/// Author: liyanjun43@jd.com
/// Date: 2021-04-23 18:07:30
/// FilePath: /mrd_flutter_framworks/lib/base/extention/mrd_string_extentinon.dart
/// Description: 
///


extension MrdStringExtension on String {
  /// 是否为空白字符串
  String get getNotNull{
     if (this == null || this == 'null') {
      return '';
    }
    return this;
  }


  /// 计算一段特定样式的文本段落的尺寸
  Size computeParagraphSize({
    @required TextStyle textStyle,
    TextAlign textAlign = TextAlign.left,
    TextDirection textDirection: TextDirection.ltr,
    double minWidth = 0.0,
    double maxWidth = double.infinity,
    int maxLines,
  }) {
    assert(textStyle != null);
    assert(textAlign != null);
    assert(textDirection != null);
    assert(minWidth != null && minWidth >= 0.0);
    assert(maxWidth != null && maxWidth >= minWidth);

    final painter = TextPainter(
      text: TextSpan(text: this, style: textStyle),
      textAlign: textAlign,
      textDirection: textDirection,
      maxLines: maxLines,
    );

    painter.layout(minWidth: minWidth, maxWidth: maxWidth);
    return painter.size;
  }

  
}