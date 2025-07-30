///
/// Author: liyanjun43@jd.com
/// Date: 2020-07-06 11:33:48
/// FilePath: /mrd_flutter_framworks/lib/res/colors.dart
/// Description: 颜色常量定义
///
/// 提供应用中使用的颜色常量
/// 包含背景色、文本色、主题色等各种颜色定义
/// 颜色命名规则：bg/text_色值，Color(小写的色值)
///
part of jd.mrd_flutter_frameworks;

/// Colours - 颜色常量类
///
/// 提供应用中使用的所有颜色常量
/// 包含背景色(bg前缀)和文本色(text前缀)两大类
///
/// 核心功能:
/// - 定义统一的颜色规范
/// - 提供主题色、背景色、文本色等常量
/// - 支持透明度变化的颜色
///
/// 使用场景:
/// - 应用主题颜色定义
/// - UI组件颜色设置
/// - 文本、背景、边框等元素的颜色定义
///
/// 命名格式: bg/text_色值  Color(小写的色值)
class Colours {
  /// 背景颜色 (Background Colors)
  ///
  /// 以bg开头的颜色常量，用于各种背景色定义
  /// 包括通用背景、主题背景、功能背景等
  static const Color bg_common = Color(0xFFEFF1F5);
  static const Color bg_white = Color(0xffffffff);
  static const Color bg_white_five = Color(0x80FFFFFF);
  static const Color bgBlack = Color(0xff000000);
  static const Color bg_dotted_line = Color(0xffE4E5E9);

  ///京驿红，主色调
  static const Color main = Color(0xffff483d);
  static const Color mainBlue = Color(0xff3c6ef0);

  static const Color mainBtnColor = Color(0xffFC3737);

  static const Color textColor1 = Color(0xff23252B);
  static const Color textColor2 = Color(0xff525765);
  static const Color textColor3 = Color(0xff868D9F);

  /// Red1：京驿红，常用于线性描边按钮/选中字体色
  /// 渐变色：用于主要核心操作按钮  Red1---Red2
  /// Red3：常用于按钮选中底色或者提示颜色
  static const Color bgRed1 = main;
  static const Color bgRed2 = Color(0xffff631f);
  static const Color bgRed3 = Color(0xfffbefee);

  /// Blue1：用于链接文字
  /// bule渐变色：常用于提示性icon  Blue1---Blue2
  /// Blue3：常用于提示信息背景色板
  static const Color bgBlue1 = Color(0xff448ee3);
  static const Color bgBlue2 = Color(0xff58a3f8);
  static const Color bgBlue3 = Color(0xffecf3fc);

  /// Green1：已完成/通过/成功提示
  /// Green渐变色：常用于提示性icon  Green1---Green2
  /// Green3：常用于提示信息背景色
  static const Color bgGreen1 = Color(0xff26a872);
  static const Color bgGreen2 = Color(0xff4ed3ab);
  static const Color bgGreen3 = Color(0xffe9f6f1);

  /// Orange1：用于提示性文字信息
  /// Orange渐变色：常用于提示性icon  Orange1---Orange2
  /// Orange2：常用于提示信息背景色
  static const Color bgOrange1 = Color(0xfffa7b14);
  static const Color bgOrange2 = Color(0xffffa533);
  static const Color bgOrange3 = Color(0xfffff5ed);

  /// Pink1
  /// Pink渐变色:  Pink1---Pink2
  /// Pink2
  static const Color bgPink1 = Color(0xffffdec3);
  static const Color bgPink2 = Color(0xfff3f3f3);

  /// Black1/Black2：常用于标题/大标题;back-2替换
  /// Black3：常用于段落、表单标题、列表内容等0x1A868D9F
  /// Black4：常用于次要信息、辅助文案
  /// Black5：用于提示性文字，按钮描边
  static const Color bgBlack1 = Color(0xff323232);
  static const Color bgBlack2 = Color(0xff404040);
  static const Color bgBlack3 = Color(0xff646464);
  static const Color bgBlack4 = Color(0xff888888);
  static const Color bgBlack5 = Color(0xffc8c8c8);
  static const Color bgBlack6 = Color(0xffe9e9e9);
  static const Color bgBlack7 = Color(0xfff4f4f4);
  static const Color bgBlack8 = Color(0xfff9f9f9);

  static const Color bg_fff6f6f6 = Color(0xfff6f6f6);
  static const Color bg_fff9f9f9 = bgBlack8;
  static const Color bg_ffd9d9d9 = Color(0xffd9d9d9);
  static const Color bg_ffffeeec = Color(0xffffeeec);
  static const Color bg_fffff1e4 = Color(0xfffff1e4);
  static const Color bg_ffb5b5b5 = Color(0xffb5b5b5);
  static const Color bg_ff3c3c3c = Color(0xff3C3C3C);
  static const Color bg_ffe3eefb = Color(0xffe3eefb);
  static const Color bg_ffe34d44 = Color(0xffe34d44);
  static const Color bg_ffff643f = Color(0xffff643f);
  static const Color bg_fffdeeed = Color(0xfffdeeed);
  static const Color bg_ffff483d = main;
  static const Color bg_fff4f4f4 = bgBlack7;
  static const Color bg_ff888888 = bgBlack4;
  static const Color bg_fffe5246 = Color(0xfffe5246);
  static const Color bg_FFF6F6F6 = Color(0xFFF6F6F6);
  static const Color bg_FFE6E6E6 = Color(0xFFE6E6E6);
  static const Color bg_ff555555 = Color(0xff555555);
  static const Color bg_ffebf1ff = Color(0xffebf1ff);
  static const Color bg_33000000 = Color(0x33000000);
  static const Color bg_ff000000 = Color(0xff000000);
  static const Color bg_ff51566e = Color(0xff51566e);
  static const Color bg_ffFFF4DA = Color(0xffFFF4DA);
  static const Color bg_66FFF4DA = Color(0x66FFF4DA);
  static const Color bg_ffffe7e5 = Color(0xffFFE7E5);
  static const Color bg_fffff5e9 = Color(0xffFFF5E9);
  static const Color bg_ffef9030 = Color(0xFFEF9030);
  static const Color bg_ffffa43b = Color(0xFFFFA43B);
  static const Color bg_ffeeeeee = Color(0xffEEEEEE);
  static const Color bg_ffe7ebef = Color(0xffE7EBEF);
  static const Color bg_ffcccccc = Color(0xFFcccccc);
  static const Color bg_66000000 = Color(0x66000000);
  static const Color bg_ff404040 = bgBlack2;
  static const Color bg_99000000 = Color(0x99000000);
  static const Color bg_ffd8d8d8 = Color(0xffd8d8d8);
  static const Color bg_99F6F6F6 = Color(0x99F6F6F6);
  static const Color bg_33404040 = Color(0x33404040);
  static const Color bg_73000000 = Color(0x73000000);
  static const Color bg_30ff483d = Color(0x30ff483d);
  static const Color bg_fffff0e2 = Color(0xfffff0e2);
  static const Color bg_ffececec = Color(0xffececec);
  static const Color bg_00000000 = Color(0x00000000);
  static const Color bg_ffE6E6E6 = Color(0xffE6E6E6);
  static const Color bg_ff75cb6a = Color(0xff75cb6a);
  static const Color bg_fff9dbda = Color(0xffF9DBDA);
  static const Color bg_fff2f2f2 = Color(0xfff2f2f2);
  static const Color bg_ff707084 = Color(0xff707084);
  static const Color bg_fffff4db = Color(0xffFFF4DB);
  static const Color bg_ffffe6d5 = Color(0xffFFE6D5);
  static const Color bg_fffff1eb = Color(0xffFFF1EB);
  static const Color bg_fffbefee = bgRed3;
  static const Color bg_ff979797 = Color(0xff979797);
  static const Color bg_ffe1251b = Color(0xffE1251B);
  static const Color bg_ffdedede = Color(0xffDEDEDE);
  static const Color bg_ff666666 = Color(0xff666666);
  static const Color bg_fffb613F = Color(0xFFFB613F);
  static const Color bg_33ff483d = Color(0x33FF483D);
  static const Color bg_ffF5D7D3 = Color(0xFFF5D7D3);
  static const Color bg_fff05741 = Color(0XFFF05741);
  static const Color bg_fffeebeb = Color(0xfffeebeb);
  static const Color bg_ffe4e5e9 = Color(0xffe4e5e9);
  static const Color bg_fff5f5F6 = Color(0xfff5f5F6);
  static const Color bg_FFBABEC7 = Color(0xFFBABEC7);
  static const Color bg_1912B35D = Color(0x1912B35D);
  static const Color bg_ff303349 = Color(0xff303349);
  static const Color bg_ffe9e9e9 = bgBlack6;
  static const Color bg_ff3c6ef0 = Color(0XFF3C6EF0);
  static const Color bg_fff9f7f7 = Color(0XFFF9F7F7);
  static const Color bg_FFE8E6E6 = Color(0xFFE8E6E6);
  static const Color bg_ccccccff = Color(0xCCCCCCFF);
  static const Color bg_fffff5ed = Color(0xFFFFF5ED);
  static const Color bg_ffebebeb = Color(0xFFEBEBEB);
  static const Color bg_b3000000 = Color(0xb3000000);
  static const Color bg_ffE4E5E9 = Color(0xffE4E5E9);
  static const Color bg_3323252B = Color(0x3323252B);
  static const Color bg_FFF1F5FB = Color(0xFFF1F5FB);
  static const Color bg_80E4E5E9 = Color(0x80E4E5E9);
  static const Color bg_FFFF7700 = Color(0xFFFF7700);
  static const Color bg_FF12B35D = Color(0xFF12B35D);

  static const Color bg_1A3C6EF0 = Color(0x1A3C6EF0);
  static const Color bg_ffABB9DA = Color(0xffABB9DA);
  static const Color bg_1AFC3737 = Color(0x1AFC3737);
  static const Color bg_FFE6EBFD = Color(0xFFE6EBFD);
  static const Color bg_FFF2F6FC = Color(0xFFF2F6FC);
  static const Color bg_1A868D9F = Color(0x1A868D9F);
  static const Color bg_003C6EF0 = Color(0x003C6EF0);
  static const Color bg_FFD29000 = Color(0xFFD29000);
  static const Color bg_FFFFF6E3 = Color(0xFFFFF6E3);
  static const Color bg_FFFC3737 = Color(0xFFFC3737);
  static const Color bg_FF868D9F = Color(0xFF868D9F);
  static const Color bg_1aFF7700 = Color(0x1aFF7700);
  static const Color bg_ff525765 = Color(0xff525765);
  static const Color bg_ffF1F2F4 = Color(0xffF1F2F4);



  ///背景颜色end

  /// 文本颜色 (Text Colors)
  ///
  /// 以text开头的颜色常量，用于各种文本颜色定义
  /// 包括标题文本、正文文本、提示文本等不同场景的文本颜色
  /// Red1：京驿红，常用于线性描边按钮/选中字体色
  /// 渐变色：用于主要核心操作按钮  Red1---Red2
  /// Red3：常用于按钮选中底色或者提示颜色
  static const Color text_white = Color(0xffffffff);
  static const Color textRed1 = main;
  static const Color textRed2 = Color(0xffff631f);
  static const Color textRed3 = Color(0xfffbefee);

  /// Blue1：用于链接文字
  /// bule渐变色：常用于提示性icon  Blue1---Blue2
  /// Blue3：常用于提示信息背景色板
  static const Color textBlue1 = Color(0xff448ee3);
  static const Color textBlue2 = Color(0xff58a3f8);
  static const Color textBlue3 = Color(0xffecf3fc);

  /// Green1：已完成/通过/成功提示
  /// Green渐变色：常用于提示性icon  Green1---Green2
  /// Green3：常用于提示信息背景色
  static const Color textGreen1 = Color(0xff26a872);
  static const Color textGreen2 = Color(0xff4ed3ab);
  static const Color textGreen3 = Color(0xffe9f6f1);

  /// Orange1：用于提示性文字信息
  /// Orange渐变色：常用于提示性icon  Orange1---Orange2
  /// Orange2：常用于提示信息背景色
  static const Color textOrange1 = Color(0xfffa7b14);
  static const Color textOrange2 = Color(0xffffa533);
  static const Color textOrange3 = Color(0xfffef1e7);

  /// Black1/Black2：常用于标题/大标题;back-2替换
  /// Black3：常用于段落、表单标题、列表内容等
  /// Black4：常用于次要信息、辅助文案
  /// Black5：用于提示性文字，按钮描边
  static const Color textBlack1 = Color(0xff323232);
  static const Color textBlack2 = Color(0xff404040);
  static const Color textBlack3 = Color(0xff646464);
  static const Color textBlack4 = Color(0xff888888);
  static const Color textBlack5 = Color(0xffC8C8C8);
  static const Color textBlack6 = Color(0xffe9e9e9);
  static const Color textBlack7 = Color(0xfff4f4f4);
  static const Color textBlack8 = Color(0xfff9f9f9);

  static const Color text_FF5B5B5B = Color(0xFF5B5B5B);
  static const Color text_FF242424 = Color(0xFF242424);
  static const Color text_FFEFEFF4 = Color(0xFFEFEFF4);
  static const Color text_ffff483d = Color(0xffff483d);
  static const Color text_fff9dbda = Color(0xfff9dbda);
  static const Color text_ff4d88ff = Color(0xff4d88ff);
  static const Color text_ff404040 = textBlack2;
  static const Color text_ff888888 = textBlack4;
  static const Color text_ffcccccc = Color(0xffcccccc);
  static const Color text_ff84460f = Color(0xff84460f);
  static const Color text_ff965e2c = Color(0xff965e2c);
  static const Color text_ff448ee3 = textBlue1;
  static const Color text_ffffe787 = Color(0xffffe787);
  static const Color text_ffcebbe4 = Color(0xffcebbe4);
  static const Color text_fff2dab7 = Color(0xfff2dab7);
  static const Color text_ffff9249 = Color(0xffff9249);
  static const Color text_ffb5b5b5 = Color(0xffb5b5b5);
  static const Color text_ffb69660 = Color(0xffb69660);
  static const Color text_fffbefee = textRed3;
  static const Color text_fff0250f = Color(0xfff0250f);
  static const Color text_fffff4b6 = Color(0xfffff4b6);
  static const Color text_ffffcbb5 = Color(0xffffcbb5);
  static const Color text_ffa38862 = Color(0xffa38862);
  static const Color text_ff7d551e = Color(0xff7d551e);
  static const Color text_ff2e2d2d = Color(0xff2e2d2d);
  static const Color text_ffd8d8d8 = Color(0xffd8d8d8);
  static const Color text_ffe34d44 = Color(0xffe34d44);
  static const Color text_ffF9911B = Color(0xffF9911B);
  static const Color text_ff525765 = Color(0xff525765);
  static const Color text_ff868d9f = Color(0xff868d9f);
  static const Color text_ff858585 = Color(0xff858585);
  static const Color text_33404040 = Color(0x33404040);
  static const Color text_99000000 = Color(0x99000000);
  static const Color text_73000000 = Color(0x73000000);
  static const Color text_ffececec = Color(0xffececec);
  static const Color text_00000000 = Color(0x00000000);
  static const Color text_ff333333 = Color(0xFF333333);
  static const Color text_ff646464 = textBlack3;
  static const Color text_ff1c1c1c = Color(0xff1c1c1c);
  static const Color text_ff707084 = Color(0xff707084);
  static const Color text_ffe49b00 = Color(0xffE49B00);
  static const Color text_ffffe6d5 = Color(0xffFFE6D5);
  static const Color text_ffb56d39 = Color(0xffB56D39);
  static const Color text_ff323232 = textBlack1;
  static const Color text_ff936733 = Color(0xff936733);
  static const Color text_ff6b0801 = Color(0xff6B0801);
  static const Color text_ffbfbfbf = Color(0xffBFBFBF);
  static const Color text_ff969696 = Color(0xff969696);
  static const Color text_ffe1251b = Color(0xffE1251B);
  static const Color text_ff6236ff = Color(0xff6236FF);
  static const Color text_ffc8c8c8 = textBlack5;
  static const Color text_ff999999 = Color(0XFF999999);
  static const Color text_ff666666 = Color(0XFF666666);
  static const Color text_fff05741 = Color(0XFFF05741);
  static const Color text_ffe9e9e9 = textBlack6;
  static const Color text_ff3c6ef0 = Color(0XFF3C6EF0);
  static const Color text_1a3c6ef0 = Color(0x1A3C6EF0);
  static const Color text_fff9f7f7 = Color(0XFFF9F7F7);
  static const Color text_ccccccff = Color(0xCCCCCCFF);
  static const Color text_ffbabec7 = Color(0xFFBABEC7);

  ///字体颜色end
}
