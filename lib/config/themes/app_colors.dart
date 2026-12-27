// Modified by Tanuvintech: Tanuvintech colours (navy, amber, linen); white page, cream strips.
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  
  // Primary Brand Colors (navy and amber)
  static const primaryNavy = Color(0xFF1B2543);
  static const secondaryNavy = Color(0xFF2A3558);
  static const darkPrimaryNavy = Color(0xFFAEB6CE);
  
  static const accentAmber = Color(0xFFFFB020);

  // Surface Colors
  static const white = Color(0xFFFFFFFF);
  static const scaffoldBackground = Color(0xFFFFFFFF);
  static const cream = Color(0xFFFFF3DA);
  static const navText = Color(0xFFD9D3C6);
  static const surfaceLight = Color(0xFFFBF8F2);
  static const black = Color(0xFF000000);
  
  // Text Colors
  static const textPrimary = primaryNavy;
  static const textSecondary = Color(0xFF3A4363);
  static const textTertiary = Color(0xFF62667A);
  static const textDisabled = Color(0x61000000);
  static const textWhite = Color(0xFFFFFFFF);
  static const textDark = primaryNavy;
  
  // Icon Colors
  static const iconSecondary = Color(0xFF3A4363);
  static const iconTertiary = Color(0xFF62667A);
  static const iconDisabled = Color(0x61000000);
  
  // Border Colors
  static const bordersLight = Color(0xFFE8DCC8);
  static const fieldBorder = Color(0xFFCFC4B0);
  static const borderError = Color(0xFFD12730);
  
  // State Colors
  static const stateOk = Color(0xFF1E8E4E);
  static const stateOff = Color(0xFF8E93A6);
  static const textError = Color(0xFFD12730);
  static const notificationInfo = Color(0xFF323232);
  static const notificationWarning = Color(0xFFdc6d1b);
  static const notificationSuccess = Color(0xFF008000);
  static const notificationError = Color(0xFFD12730);
  
  // Overlay Colors
  static const bgOverlay = Color(0x61000000);
  static const cameraBackground = Color(0xFF828282);
  
  // Selection and Focus Colors
  static const selectionColor = Color(0x331B2543); // primaryNavy with 20% opacity
  static const focusColor = primaryNavy;
  
  // Material Color Swatch for Primary Blue
  static const MaterialColor primarySwatch = MaterialColor(0xFF1B2543, <int, Color>{
    50: Color(0xFFE9EBF1),
    100: Color(0xFFC8CDDB),
    200: Color(0xFF9AA3BC),
    300: Color(0xFF5B678C),
    400: Color(0xFF3D486C),
    500: primaryNavy,
    600: secondaryNavy,
    700: Color(0xFF161F39),
    800: Color(0xFF11182D),
    900: Color(0xFF0B1020),
  });
  
  // Dark Theme Material Color Swatch
  static const MaterialColor darkPrimarySwatch = MaterialColor(0xFF1B2543, <int, Color>{
    50: Color(0xFFE9EBF1),
    100: Color(0xFFC8CDDB),
    200: Color(0xFF9AA3BC),
    300: Color(0xFF5B678C),
    400: Color(0xFF3D486C),
    500: darkPrimaryNavy,
    600: secondaryNavy,
    700: Color(0xFF161F39),
    800: primaryNavy,
    900: Color(0xFF0B1020),
  });
  
  // Getters for dynamic color access
  static Color get appPrimaryColor => primaryNavy;
}
