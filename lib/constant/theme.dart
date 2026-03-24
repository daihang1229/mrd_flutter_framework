import 'package:flutter/material.dart';
import 'package:mrd_flutter_framworks/mrd_flutter_framworks.dart';

class AppThemes {
  static JDLUIKitThemeData getM2ThemeData({
    Color primaryColor = const Color(0xFFFC3737),
    double scaleFactor = 1.0,
  }) {
    return JDLUIKitThemeData(
      pageStatusTheme: const JDLPageStatusThemeData(
        refreshButtonWidth: 88,
        configs: JDLPageStatusConfigs(
          emptyConfig: JDLPageStatusEmptyConfig(
            imageWidth: 80,
            imagePath: 'packages/jdl_design_flutter/assets/images/icon_status_empty_no_task.png',
          ),
        ),
      ),
      colorTheme: JDLColorThemeData(
        primary: primaryColor,
        placeholder: const Color(0xFFBABEC7),
      ),
      appBarTheme: JDLAppBarThemeData(
        height: 44,
        showTitleDivider: false,
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        onNativePop:() {
          // 使用我们自定义的原生退出
          CommonChannel.onBackPress();
        },
      ),
      appBarActionTheme: JDLAppBarActionThemeData(
        iconSize: 20,
        fontSize: 16,
      ),
      sizeTheme: JDLSizeThemeData(
        spacingMini: 4 / scaleFactor,
        spacingSmall: 8 / scaleFactor,
        spacing: 12 / scaleFactor,
        spacingLarge: 16 / scaleFactor,
        spacingLargeExtra: 20 / scaleFactor,
        radiusMini: 2 / scaleFactor,
        radiusSmall: 4 / scaleFactor,
        radius: 8 / scaleFactor,
        radiusLarge: 12 / scaleFactor,
        radiusLargeExtra: 16 / scaleFactor,
        scaleSize: 1,
      ),
      tabBarTheme: JDLTabBarThemeData(
        tabHeight: 44,
        numberBadgeType: JDLTabBarNumberBadgeType.pureNumber,
        maxShowNumber: 99,
      ),
      dialogHeaderTheme: JDLDialogHeaderThemeData(
        titleCenter: false,
        sizeConfig: JDLDialogHeaderSizeConfigure(
          sizeStyle: JDLDialogHeaderSizeStyle(hPadding: 12 / scaleFactor, height: 40),
        ),
      ),
      dialogFooterTheme: JDLDialogFooterThemeData(
        resetButtonStyle: JDLButtonStyles.grayLightBase(size: JDLButtonSize.large),
      ),
      textFieldTheme: JDLTextFieldThemeData(
        // scanCode: JdeScanCode.scanQrCode,
        discardSoftKeyboard: false,
        onFocusSelectAll: false,
        showScanButton: false,
        sizeConfig: JDLInputSizeConfig(
          normal: JDLInputNormalSizeStyle(
            fontSize: 14,
          ),
        ),
      ),
      alertTheme: JDLAlertThemeData(
        showDivider: false,
      ),
      bottomBarTheme: JDLBottomBarThemeData(
        moreBtnPopType: JDLBottomBarMoreButtonPopType.popMenu,
        moreBtnText: '更多',
        moreBtnStyleType: JDLBottomBarMoreButtonStyle.withArrow,
        maxButtonCount: 3,
        sizeConfig: JDLBottomBarSizeConfigure(
          padding: JDLEdgeInsetsDirectional.all(12 / scaleFactor),
          buttonSpacing: 8,
        ),
      ),
      buttonTheme: JDLButtonThemeData(
        debounceMilliseconds: 1000,
        sizeConfig: JDLButtonSizeConfig(
          largeExtra: JDLLargeExtraButtonStyle(
            fontSize: 16,
            height: 48,
            hPadding: 24 / scaleFactor,
            cornerRadius: 8 / scaleFactor,
            iconSize: 18,
            gap: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.w600,
          ),
          large: JDLLargeButtonStyle(
            fontSize: 16,
            height: 40,
            hPadding: 24 / scaleFactor,
            cornerRadius: 8 / scaleFactor,
            iconSize: 18,
            gap: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.normal,
          ),
          normal: JDLNormalButtonStyle(
            hPadding: 16 / scaleFactor,
            fontSize: 16,
            height: 36,
            cornerRadius: 8 / scaleFactor,
            iconSize: 18,
            gap: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.normal,
          ),
          small: JDLSmallButtonStyle(
            fontSize: 14,
            height: 32,
            hPadding: 16 / scaleFactor,
            cornerRadius: 8 / scaleFactor,
            iconSize: 16,
            gap: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.normal,
          ),
          mini: JDLMiniButtonStyle(
            fontSize: 14,
            height: 24,
            hPadding: 12 / scaleFactor,
            cornerRadius: 8 / scaleFactor,
            iconSize: 16,
            gap: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      selectButtonTheme: JDLSelectButtonThemeData(
        defaultSize: JDLSelectButtonSize.large,
      ),
      labelTheme: JDLLabelThemeData(
        sizeConfig: JDLLabelSizeConfig(
          mini: JDLMiniLabelStyle(
            height: 14,
            fontSize: 8,
            iconSize: 10,
            hPadding: 8 / scaleFactor,
            gap: 2 / scaleFactor,
            cornerRadius: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.w400,
          ),
          small: JDLSmallLabelStyle(
            hPadding: 8 / scaleFactor,
            height: 16,
            fontSize: 10,
            iconSize: 12,
            gap: 2 / scaleFactor,
            cornerRadius: 2 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.w400,
          ),
          normal: JDLNormalLabelStyle(
            hPadding: 8 / scaleFactor,
            height: 22,
            fontSize: 12,
            iconSize: 14,
            gap: 4 / scaleFactor,
            cornerRadius: 4 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.w500,
          ),
          large: JDLLargeLabelStyle(
            hPadding: 8 / scaleFactor,
            height: 26,
            fontSize: 14,
            iconSize: 16,
            gap: 4 / scaleFactor,
            cornerRadius: 4 / scaleFactor,
            borderWidth: 1 / scaleFactor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      dotBadgeTheme: JDLDotBadgeThemeData(
        color: JDLColors.red,
        showBorder: false,
        size: 6 * scaleFactor,
      ),
      badgeTheme: JDLBadgeThemeData(
        backgroundColor: JDLColors.red,
        fontSize: 12 * scaleFactor,
      ),
      cardTheme: JDLCardThemeData(
        borderRadius: const BorderRadiusDirectional.all(Radius.circular(8)),
        itemTheme: JDLCardItemThemeData(
          titleValueAlignment: JDLCardItemTitleValueAlignment.baseline,
          titleValueSpacing: 8,
          verticalSpacing: 8,
          titleStyle: TextStyle(
            fontSize: 14 * scaleFactor,
            color: JDLColors.placeholder,
          ),
          valueStyle: TextStyle(
            fontSize: 14 * scaleFactor,
            color: JDLColors.black,
          ),
        ),
      ),
    ).scale(scaleFactor);
  }
}
