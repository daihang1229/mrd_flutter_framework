///
/// Author: liyanjun43@jd.com
/// Date: 2021-05-06 11:29:07
/// FilePath: /mrd_flutter_framworks/lib/base/config.dart
/// Description:
///
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

export 'package:mrd_flutter_framworks/base/mrd_base_page_state.dart';

GlobalKey<NavigatorState> comNavigatorKey = GlobalKey();

class Config {
  static const DEBUG = !kReleaseMode;

  ///是否是调试环节
  static const IS_FLUTTER = true;
  static const PACKAGE_MRD = "mrd_flutter_framworks";
}
