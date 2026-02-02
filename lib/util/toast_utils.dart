///
/// Author: 京东物流移动研发部
/// Date: 2021-05-06
/// FilePath: /mrd_flutter_framworks/lib/util/toast_utils.dart
/// Description: Toast提示工具类，提供各种样式的Toast提示功能
///
part of '../mrd_flutter_framworks.dart';

/// 亮色主题的loading动画
///
/// 白色环形加载动画，用于深色背景
const mrdLightLoading = SpinKitRing(
  color: Color.fromRGBO(255, 255, 255, 0.5),
  size: 35,
  lineWidth: 5,
);

/// 暗色主题的loading动画
///
/// 黑色环形加载动画，用于浅色背景
const mrdDarkLoading = SpinKitRing(
  color: Color.fromRGBO(0, 0, 0, 0.5),
  size: 35,
  lineWidth: 5,
);

/// Toast的文本样式
///
/// 统一的Toast文本样式，白色16号字体
const toastTextStyle = TextStyle(fontSize: 16, color: Colors.white);

/// Toast的背景圆角
///
/// 统一的Toast背景圆角样式，4像素圆角
const toastBorderRadius = BorderRadius.all(Radius.circular(4));