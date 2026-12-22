import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Elevation, ambient shadow, and sunrise glow tokens from DESIGN.md.
class AppShadows {
  AppShadows._();

  static List<BoxShadow> ambient(AppColorScheme colors) => [
        BoxShadow(
          color: colors.ambientShadow,
          blurRadius: 28,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> centerTap(AppColorScheme colors) => [
        BoxShadow(
          color: colors.tapShadow,
          blurRadius: 32,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> playPrimary(AppColorScheme colors) => [
        BoxShadow(
          color: colors.playShadow,
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];

  static RadialGradient sunriseGlow(AppColorScheme colors) => RadialGradient(
        colors: [colors.glowCenter, colors.glowMid, colors.glowEdge],
        stops: const [0.0, 0.42, 0.72],
      );

  static RadialGradient playerGlow(AppColorScheme colors) => RadialGradient(
        colors: [colors.playerGlowCenter, colors.glowMid, colors.glowEdge],
        stops: const [0.0, 0.45, 0.72],
      );
}
