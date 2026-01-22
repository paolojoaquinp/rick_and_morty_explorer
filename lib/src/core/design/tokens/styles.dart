import 'package:flutter/material.dart';
import 'palette.dart';

/// Text Styles based on design system
abstract class AppTextStyle {
  // Font families
  static const String fontFamilyDisplay = 'Raleway';
  static const String fontFamilyBody = 'Rubik';

  // Display styles (for headings and hero text)
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontWeight: FontWeight.w900,
    fontSize: 64,
    height: 1.4,
    color: Palette.textPrimary,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontWeight: FontWeight.w900,
    fontSize: 48,
    height: 1.4,
    color: Palette.textPrimary,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontWeight: FontWeight.w900,
    fontSize: 32,
    height: 1.4,
    color: Palette.textPrimary,
  );

  // Heading styles
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    height: 1.4,
    color: Palette.textPrimary,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    height: 1.4,
    color: Palette.textPrimary,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w600,
    fontSize: 20,
    height: 1.4,
    color: Palette.textPrimary,
  );

  // Body styles
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 1.5,
    color: Palette.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.5,
    color: Palette.textSecondary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.5,
    color: Palette.textTertiary,
  );

  // Button styles
  static const TextStyle button = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontWeight: FontWeight.w900,
    fontSize: 16,
    height: 1.4,
    color: Palette.textOnPrimary,
    letterSpacing: 0.5,
  );

  static const TextStyle buttonLarge = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontWeight: FontWeight.w900,
    fontSize: 20,
    height: 1.4,
    color: Palette.textOnPrimary,
    letterSpacing: 0.5,
  );

  // Label styles
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 1.4,
    color: Palette.textPrimary,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 1.4,
    color: Palette.textSecondary,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamilyBody,
    fontWeight: FontWeight.w500,
    fontSize: 10,
    height: 1.4,
    color: Palette.textTertiary,
  );
}
