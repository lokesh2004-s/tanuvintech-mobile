// Modified by Tanuvintech: the phone's own font (it has Tamil); nothing is downloaded from Google Fonts.
import 'package:flutter/material.dart';

/// Text styles aligned with Figma design system
/// Using the system font with consistent weights and spacing
abstract final class TbTextStyles {
  // Title Styles - for headings and important text
  static const titleLarge = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 28,
    height: 1.28, // 36px line height
    letterSpacing: 0.25,
  );

  static const titleMedium = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 24,
    height: 1.33, // 32px line height
    letterSpacing: 0,
  );

  static const titleSmall = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 20,
    height: 1.2, // 24px line height
    letterSpacing: 0.01,
  );

  static const titleXs = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 18,
    height: 1.33, // 24px line height
    letterSpacing: 0.15,
  );

  // Body Styles - for main content text
  static const bodyLarge = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 1.5, // 24px line height
    letterSpacing: 0.15,
  );

  static const bodyMedium = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.43, // 20px line height
    letterSpacing: 0.2,
  );

  static const bodySmall = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.33, // 16px line height
    letterSpacing: 0.4,
  );

  static const bodyRegular = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 17,
    height: 1.5, // 25.5px line height
    letterSpacing: -0.41,
  );

  // Label Styles - for buttons, form labels, and UI elements
  static const labelLarge = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 1.5, // 24px line height
    letterSpacing: 0.25,
  );

  static const labelMedium = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 1.43, // 20px line height
    letterSpacing: 0.25,
  );

  static const labelSmall = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.33, // 16px line height
    letterSpacing: 0.4,
  );

  // Additional styles for specific use cases
  static const titleSmallSb = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 20,
    height: 1.2, // 24px line height
    letterSpacing: 0.01,
  );

  // Caption style for very small text
  static const caption = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 11,
    height: 1.45, // 16px line height
    letterSpacing: 0.25,
  );

  // Button text style
  static const button = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 1.43, // 20px line height
    letterSpacing: 0.25,
  );
}
