///
/// The `Palette` class defines a set of color constants for Rick and Morty Explorer.
///

// ignore_for_file: dangling_library_doc_comments

import 'package:flutter/material.dart' show Color, LinearGradient, Alignment, Colors;

abstract class Palette {
  // ============================================================================
  // PRIMARY BRAND COLORS
  // ============================================================================
  
  /// Portal Purple - Main brand color
  static const Color primary = Color(0xFF9700ED);
  static const Color primaryLight = Color(0xFFB44AFF);
  static const Color primaryDark = Color(0xFF7300B8);
  
  /// Purple shades for gradients and variants
  static const Color purple50 = Color(0xFFF3E5FF);
  static const Color purple100 = Color(0xFFE1BFFF);
  static const Color purple200 = Color(0xFFCE94FF);
  static const Color purple300 = Color(0xFFBB69FF);
  static const Color purple400 = Color(0xFFAC48FF);
  static const Color purple500 = Color(0xFF9700ED);
  static const Color purple600 = Color(0xFF8600D6);
  static const Color purple700 = Color(0xFF7300B8);
  static const Color purple800 = Color(0xFF610099);
  static const Color purple900 = Color(0xFF42006B);

  // ============================================================================
  // SECONDARY / ACCENT COLORS  
  // ============================================================================
  
  /// Cyan/Teal - Portal energy accent
  static const Color accent = Color(0xFF00D4FF);
  static const Color accentLight = Color(0xFF66E5FF);
  static const Color accentDark = Color(0xFF00A3C7);
  
  /// Pink/Coral - Warm accent for highlights
  static const Color coral = Color(0xFFFF6B6B);
  static const Color coralLight = Color(0xFFFF9999);
  static const Color coralDark = Color(0xFFE54545);

  // ============================================================================
  // BACKGROUND COLORS
  // ============================================================================
  
  /// Main dark background
  static const Color background = Color(0xFF101113);
  static const Color backgroundSecondary = Color(0xFF1A1B1E);
  static const Color backgroundTertiary = Color(0xFF242529);
  
  /// Surface colors for cards and elevated elements
  static const Color surface = Color(0xFF1E1F23);
  static const Color surfaceLight = Color(0xFF2A2B30);
  static const Color surfaceElevated = Color(0xFF303136);

  // ============================================================================
  // TEXT COLORS
  // ============================================================================
  
  /// Primary text on dark backgrounds
  static const Color textPrimary = Color(0xFFDDDDDD);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color textTertiary = Color(0xFF777777);
  static const Color textDisabled = Color(0xFF555555);
  
  /// Text on light/colored backgrounds
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnLight = Color(0xFF101113);

  // ============================================================================
  // SEMANTIC COLORS
  // ============================================================================
  
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB300);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // ============================================================================
  // NEUTRAL COLORS
  // ============================================================================
  
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // ============================================================================
  // BORDER / DIVIDER COLORS
  // ============================================================================
  
  static const Color border = Color(0xFF2A2B30);
  static const Color borderLight = Color(0xFF3A3B40);
  static const Color divider = Color(0xFF2A2B30);

  // ============================================================================
  // GRADIENTS
  // ============================================================================
  
  /// Portal gradient (purple to cyan)
  static LinearGradient get portalGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF9700ED),
          Color(0xFF00D4FF),
        ],
      );
  
  /// Card gradient (subtle purple tint)
  static LinearGradient get cardGradient => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFE8D5F5),
          Color(0xFFD5E8F5),
        ],
      );
  
  /// Banner gradient (purple with coral accent)
  static LinearGradient get bannerGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF8B7EC8),
          Color(0xFFE8A5A5),
        ],
      );

  /// Dark overlay gradient for cards with images
  static LinearGradient get cardOverlayGradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          black.withValues(alpha: 0.7),
        ],
        stops: const [0.4, 1.0],
      );
}
