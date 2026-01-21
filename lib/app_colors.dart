import 'package:flutter/material.dart';

/// Design tokens from Figma "Swipes" screen
class AppColors {
  AppColors._();

  // Primary colors (Pink palette)
  static const Color primary50 = Color(0xFFFEF1F5);
  static const Color primary100 = Color(0xFFFEE5EE);
  static const Color primary200 = Color(0xFFFECCDE);
  static const Color primary300 = Color(0xFFFF8CB3); // Base
  static const Color primary400 = Color(0xFFFE6897);
  static const Color primary500 = Color(0xFFF83C73);

  // Neutral colors
  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral30 = Color(0xFF5E5E5E);
  static const Color neutral40 = Color(0xFF303030);

  // Label colors
  static const Color labelPrimary = Color(0xFF000000);

  // Gradients
  static LinearGradient get cardOverlayGradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          Colors.black.withValues(alpha: 0.6),
        ],
        stops: const [0.4, 1.0],
      );
}
