///
/// Author: liyanjun43@jd.com
/// Date: 2021-08-18 18:30:49
/// FilePath: /mrd_flutter_framworks/lib/common/text_scale_provider.dart
/// Description:
///
///
part of jd.mrd_flutter_frameworks;

import 'package:flutter/cupertino.dart';

class TextScaleProvider with ChangeNotifier {
  //sp存值
  static const String TEXT_SCALE = "text_scale";

  //默认字体
  static const double TEXT_SCALE_DEFAULT = TEXT_SCALE_LARGE;

  //标准字体
  static const double TEXT_SCALE_STANDARD = 1.0;

  //大字体
  static const double TEXT_SCALE_LARGE = 1.2;

  double _textScale = TEXT_SCALE_DEFAULT;

  double get textScale => _textScale;

  // 设置初始化字体大小
  TextScaleProvider() {
    _save(SpUtil.getDouble(TEXT_SCALE)!);
  }

  /// 获取不随系统大小改变而变
  Widget getNoChangeSizeWidget(BuildContext context, Widget child) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1)),
      child: child,
    );
  }

  //修改字体大小
  changeTextScale(double textScale) {
    _save(textScale);
    notifyListeners();
  }

  //保存数据
  _save(double textScale) {
    if (textScale == 0.0) {
      textScale = TEXT_SCALE_DEFAULT;
    }
    SpUtil.putDouble(TEXT_SCALE, textScale);
    _textScale = textScale;
  }

  //获取字体释义
  String getTextScaleDefinition() {
    if (_textScale == TEXT_SCALE_STANDARD) {
      return "标准字体";
    } else if (_textScale == TEXT_SCALE_LARGE) {
      return "大字体";
    }
    if (TEXT_SCALE_DEFAULT == TEXT_SCALE_STANDARD) {
      return "标准字体";
    } else if (TEXT_SCALE_DEFAULT == TEXT_SCALE_LARGE) {
      return "大字体";
    }
    return "";
  }
}
