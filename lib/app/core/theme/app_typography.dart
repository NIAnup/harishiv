import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

/// Typography tokens from DESIGN.md.
///
/// Families:
/// - Alegreya: headings, titles, and large tabular counter numerals
/// - Lato: body copy, navigation labels, and metadata
/// - Noto Serif Devanagari: Hindi & Sanskrit mantras
class AppTypography {
  AppTypography._();

  static const List<FontFeature> tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static const TextStyle displayLg = TextStyle(
    fontFamily: AppAssets.fontAlegreya,
    fontSize: 56,
    fontWeight: FontWeight.w600,
    height: 64 / 56,
    letterSpacing: -0.5,
    fontFeatures: tabularFigures,
  );

  static const TextStyle displayLgMobile = TextStyle(
    fontFamily: AppAssets.fontAlegreya,
    fontSize: 44,
    fontWeight: FontWeight.w600,
    height: 50 / 44,
    letterSpacing: -0.5,
    fontFeatures: tabularFigures,
  );

  static const TextStyle headlineLg = TextStyle(
    fontFamily: AppAssets.fontAlegreya,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 40 / 32,
    letterSpacing: -0.25,
    fontFeatures: tabularFigures,
  );

  static const TextStyle headlineMd = TextStyle(
    fontFamily: AppAssets.fontAlegreya,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    letterSpacing: 0,
    fontFeatures: tabularFigures,
  );

  static const TextStyle devanagariLg = TextStyle(
    fontFamily: AppAssets.fontDevanagari,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 38 / 26,
    letterSpacing: 0,
  );

  static const TextStyle devanagariTitle = TextStyle(
    fontFamily: AppAssets.fontDevanagari,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 30 / 20,
    letterSpacing: 0,
  );

  static const TextStyle devanagariMd = TextStyle(
    fontFamily: AppAssets.fontDevanagari,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 24 / 16,
    letterSpacing: 0,
  );

  static const TextStyle devanagariPlayer = TextStyle(
    fontFamily: AppAssets.fontDevanagari,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 36 / 24,
    letterSpacing: 0,
  );

  static const TextStyle titleMd = TextStyle(
    fontFamily: AppAssets.fontAlegreya,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    letterSpacing: 0,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 17,
    fontWeight: FontWeight.w400,
    height: 26 / 17,
    letterSpacing: 0.1,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 22 / 15,
    letterSpacing: 0.15,
  );

  static const TextStyle labelLg = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 20 / 15,
    letterSpacing: 0.25,
  );

  static const TextStyle labelMd = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 18 / 13,
    letterSpacing: 0.3,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.3,
  );

  /// Subtle chart axis label matching the Stitch Month SVG (10px Lato).
  static const TextStyle chartAxis = TextStyle(
    fontFamily: AppAssets.fontLato,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 14 / 10,
    letterSpacing: 0.2,
    fontFeatures: tabularFigures,
  );

  static TextTheme buildTextTheme(Color onSurface, Color onSurfaceVariant) {
    return TextTheme(
      displayLarge: displayLg.copyWith(color: onSurface),
      displayMedium: displayLgMobile.copyWith(color: onSurface),
      headlineLarge: headlineLg.copyWith(color: onSurface),
      headlineMedium: headlineMd.copyWith(color: onSurface),
      titleLarge: titleMd.copyWith(color: onSurface),
      titleMedium: titleMd.copyWith(color: onSurface),
      bodyLarge: bodyLg.copyWith(color: onSurface),
      bodyMedium: bodyMd.copyWith(color: onSurfaceVariant),
      labelLarge: labelLg.copyWith(color: onSurface),
      labelMedium: labelMd.copyWith(color: onSurfaceVariant),
      labelSmall: labelSm.copyWith(color: onSurfaceVariant),
    );
  }
}
