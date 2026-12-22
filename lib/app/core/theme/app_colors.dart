import 'package:flutter/material.dart';

/// Semantic color palette from DESIGN.md ("Naam Jap — Sunrise Temple Design System").
///
/// Use [AppColors.of(context)] inside widgets so light and dark polarity switch
/// cleanly without hardcoding colors in views.
class AppColors {
  AppColors._();

  // Brand & accent tokens (shared across light & dark)
  static const Color primary = Color(0xFFA84B12);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color saffron = Color(0xFFE8731A);
  static const Color onSaffron = Color(0xFF141413);
  static const Color saffronSoft = Color(0xFFFFEDE5);
  static const Color onSaffronSoft = Color(0xFF522300);
  static const Color deepSaffron = Color(0xFFA84B12);
  static const Color onDeepSaffron = Color(0xFFFFFFFF);
  static const Color terracotta = Color(0xFFD97757);
  static const Color onTerracotta = Color(0xFF141413);
  static const Color terracottaSoft = Color(0xFFFFEDE6);
  static const Color onTerracottaSoft = Color(0xFF562000);
  static const Color marigold = Color(0xFFF2B134);
  static const Color onMarigold = Color(0xFF141413);
  static const Color marigoldSoft = Color(0xFFFFEED9);
  static const Color onMarigoldSoft = Color(0xFF422C00);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  // Light polarity neutrals
  static const Color lightSurface = Color(0xFFFAF9F5);
  static const Color lightSurfaceContainer = Color(0xFFF0EEE6);
  static const Color lightSurfaceContainerHigh = Color(0xFFE6E3D8);
  static const Color lightOnSurface = Color(0xFF141413);
  static const Color lightOnSurfaceVariant = Color(0xFF5E5B54);
  static const Color lightOutline = Color(0xFF76726A);
  static const Color lightOutlineVariant = Color(0xFFE2DFD5);
  static const Color lightBeadInactive = Color(0xFFD9D5C9);
  static const Color lightScrim = Color(0x66141413);
  static const Color lightAmbientShadow = Color(0x0D141413);
  static const Color lightTapShadow = Color(0x0F141413);
  static const Color lightPlayShadow = Color(0x47A84B12);

  // Dark polarity neutrals
  static const Color darkSurface = Color(0xFF1A1815);
  static const Color darkSurfaceContainer = Color(0xFF262320);
  static const Color darkSurfaceContainerHigh = Color(0xFF322E2A);
  static const Color darkOnSurface = Color(0xFFFAF9F5);
  static const Color darkOnSurfaceVariant = Color(0xFFB8B3AA);
  static const Color darkOutline = Color(0xFF848078);
  static const Color darkOutlineVariant = Color(0xFF36322D);
  static const Color darkBeadInactive = Color(0xFF47423C);
  static const Color darkScrim = Color(0x99000000);
  static const Color darkAmbientShadow = Color(0x59000000);
  static const Color darkTapShadow = Color(0x59000000);
  static const Color darkPlayShadow = Color(0x52A84B12);

  // Glow tints
  static const Color sunriseGlowCenterLight = Color(0x33E8731A);
  static const Color sunriseGlowMidLight = Color(0x1AF2B134);
  static const Color sunriseGlowEdgeLight = Color(0x00FAF9F5);

  static const Color sunriseGlowCenterDark = Color(0x38E8731A);
  static const Color sunriseGlowMidDark = Color(0x14F2B134);
  static const Color sunriseGlowEdgeDark = Color(0x001A1815);

  static const Color playerGlowCenterLight = Color(0x38E8731A);
  static const Color playerGlowCenterDark = Color(0x3DE8731A);

  static const double opacityLineArtSubtle = 0.20;
  static const double opacitySunriseHeader = 0.25;
  static const double opacityCurrentBeadHalo = 0.35;
  static const double opacityThreadLine = 0.70;
  static const double opacityTapPadFill = 0.70;
  static const double opacityMandalaRing = 0.55;
  static const double opacityMandalaPetal = 0.75;
  static const double opacityMandalaInnerFill = 0.65;
  static const double opacityHeatmapLow = 0.60;
  static const double opacityAreaTop = 0.35;
  static const double opacityAreaBottom = 0.02;
  static const double opacityDismissHover = 0.20;

  static const Color transparent = Color(0x00000000);

  static AppColorScheme of(BuildContext context) {
    return Theme.of(context).extension<AppColorScheme>() ??
        AppColorScheme.light;
  }
}

/// ThemeExtension providing resolved light/dark semantic colors.
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.isDark,
    required this.primary,
    required this.onPrimary,
    required this.saffron,
    required this.onSaffron,
    required this.saffronSoft,
    required this.onSaffronSoft,
    required this.deepSaffron,
    required this.onDeepSaffron,
    required this.terracotta,
    required this.onTerracotta,
    required this.terracottaSoft,
    required this.onTerracottaSoft,
    required this.marigold,
    required this.onMarigold,
    required this.marigoldSoft,
    required this.onMarigoldSoft,
    required this.error,
    required this.onError,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.beadInactive,
    required this.activeAccentText,
    required this.scrim,
    required this.ambientShadow,
    required this.tapShadow,
    required this.playShadow,
    required this.glowCenter,
    required this.glowMid,
    required this.glowEdge,
    required this.playerGlowCenter,
    required this.switchThumb,
  });

  final bool isDark;
  final Color primary;
  final Color onPrimary;
  final Color saffron;
  final Color onSaffron;
  final Color saffronSoft;
  final Color onSaffronSoft;
  final Color deepSaffron;
  final Color onDeepSaffron;
  final Color terracotta;
  final Color onTerracotta;
  final Color terracottaSoft;
  final Color onTerracottaSoft;
  final Color marigold;
  final Color onMarigold;
  final Color marigoldSoft;
  final Color onMarigoldSoft;
  final Color error;
  final Color onError;
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color beadInactive;
  final Color activeAccentText;
  final Color scrim;
  final Color ambientShadow;
  final Color tapShadow;
  final Color playShadow;
  final Color glowCenter;
  final Color glowMid;
  final Color glowEdge;
  final Color playerGlowCenter;
  final Color switchThumb;

  static const AppColorScheme light = AppColorScheme(
    isDark: false,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    saffron: AppColors.saffron,
    onSaffron: AppColors.onSaffron,
    saffronSoft: AppColors.saffronSoft,
    onSaffronSoft: AppColors.onSaffronSoft,
    deepSaffron: AppColors.deepSaffron,
    onDeepSaffron: AppColors.onDeepSaffron,
    terracotta: AppColors.terracotta,
    onTerracotta: AppColors.onTerracotta,
    terracottaSoft: AppColors.terracottaSoft,
    onTerracottaSoft: AppColors.onTerracottaSoft,
    marigold: AppColors.marigold,
    onMarigold: AppColors.onMarigold,
    marigoldSoft: AppColors.marigoldSoft,
    onMarigoldSoft: AppColors.onMarigoldSoft,
    error: AppColors.error,
    onError: AppColors.onError,
    surface: AppColors.lightSurface,
    surfaceContainer: AppColors.lightSurfaceContainer,
    surfaceContainerHigh: AppColors.lightSurfaceContainerHigh,
    onSurface: AppColors.lightOnSurface,
    onSurfaceVariant: AppColors.lightOnSurfaceVariant,
    outline: AppColors.lightOutline,
    outlineVariant: AppColors.lightOutlineVariant,
    beadInactive: AppColors.lightBeadInactive,
    activeAccentText: AppColors.deepSaffron,
    scrim: AppColors.lightScrim,
    ambientShadow: AppColors.lightAmbientShadow,
    tapShadow: AppColors.lightTapShadow,
    playShadow: AppColors.lightPlayShadow,
    glowCenter: AppColors.sunriseGlowCenterLight,
    glowMid: AppColors.sunriseGlowMidLight,
    glowEdge: AppColors.sunriseGlowEdgeLight,
    playerGlowCenter: AppColors.playerGlowCenterLight,
    switchThumb: AppColors.lightSurface,
  );

  static const AppColorScheme dark = AppColorScheme(
    isDark: true,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    saffron: AppColors.saffron,
    onSaffron: AppColors.onSaffron,
    saffronSoft: AppColors.saffronSoft,
    onSaffronSoft: AppColors.onSaffronSoft,
    deepSaffron: AppColors.deepSaffron,
    onDeepSaffron: AppColors.onDeepSaffron,
    terracotta: AppColors.terracotta,
    onTerracotta: AppColors.onTerracotta,
    terracottaSoft: AppColors.terracottaSoft,
    onTerracottaSoft: AppColors.onTerracottaSoft,
    marigold: AppColors.marigold,
    onMarigold: AppColors.onMarigold,
    marigoldSoft: AppColors.marigoldSoft,
    onMarigoldSoft: AppColors.onMarigoldSoft,
    error: AppColors.error,
    onError: AppColors.onError,
    surface: AppColors.darkSurface,
    surfaceContainer: AppColors.darkSurfaceContainer,
    surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
    onSurface: AppColors.darkOnSurface,
    onSurfaceVariant: AppColors.darkOnSurfaceVariant,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkOutlineVariant,
    beadInactive: AppColors.darkBeadInactive,
    activeAccentText: AppColors.saffron,
    scrim: AppColors.darkScrim,
    ambientShadow: AppColors.darkAmbientShadow,
    tapShadow: AppColors.darkTapShadow,
    playShadow: AppColors.darkPlayShadow,
    glowCenter: AppColors.sunriseGlowCenterDark,
    glowMid: AppColors.sunriseGlowMidDark,
    glowEdge: AppColors.sunriseGlowEdgeDark,
    playerGlowCenter: AppColors.playerGlowCenterDark,
    switchThumb: AppColors.lightSurface,
  );

  @override
  AppColorScheme copyWith({
    bool? isDark,
    Color? primary,
    Color? onPrimary,
    Color? saffron,
    Color? onSaffron,
    Color? saffronSoft,
    Color? onSaffronSoft,
    Color? deepSaffron,
    Color? onDeepSaffron,
    Color? terracotta,
    Color? onTerracotta,
    Color? terracottaSoft,
    Color? onTerracottaSoft,
    Color? marigold,
    Color? onMarigold,
    Color? marigoldSoft,
    Color? onMarigoldSoft,
    Color? error,
    Color? onError,
    Color? surface,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? beadInactive,
    Color? activeAccentText,
    Color? scrim,
    Color? ambientShadow,
    Color? tapShadow,
    Color? playShadow,
    Color? glowCenter,
    Color? glowMid,
    Color? glowEdge,
    Color? playerGlowCenter,
    Color? switchThumb,
  }) {
    return AppColorScheme(
      isDark: isDark ?? this.isDark,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      saffron: saffron ?? this.saffron,
      onSaffron: onSaffron ?? this.onSaffron,
      saffronSoft: saffronSoft ?? this.saffronSoft,
      onSaffronSoft: onSaffronSoft ?? this.onSaffronSoft,
      deepSaffron: deepSaffron ?? this.deepSaffron,
      onDeepSaffron: onDeepSaffron ?? this.onDeepSaffron,
      terracotta: terracotta ?? this.terracotta,
      onTerracotta: onTerracotta ?? this.onTerracotta,
      terracottaSoft: terracottaSoft ?? this.terracottaSoft,
      onTerracottaSoft: onTerracottaSoft ?? this.onTerracottaSoft,
      marigold: marigold ?? this.marigold,
      onMarigold: onMarigold ?? this.onMarigold,
      marigoldSoft: marigoldSoft ?? this.marigoldSoft,
      onMarigoldSoft: onMarigoldSoft ?? this.onMarigoldSoft,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      surface: surface ?? this.surface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      beadInactive: beadInactive ?? this.beadInactive,
      activeAccentText: activeAccentText ?? this.activeAccentText,
      scrim: scrim ?? this.scrim,
      ambientShadow: ambientShadow ?? this.ambientShadow,
      tapShadow: tapShadow ?? this.tapShadow,
      playShadow: playShadow ?? this.playShadow,
      glowCenter: glowCenter ?? this.glowCenter,
      glowMid: glowMid ?? this.glowMid,
      glowEdge: glowEdge ?? this.glowEdge,
      playerGlowCenter: playerGlowCenter ?? this.playerGlowCenter,
      switchThumb: switchThumb ?? this.switchThumb,
    );
  }

  @override
  AppColorScheme lerp(ThemeExtension<AppColorScheme>? other, double t) {
    if (other is! AppColorScheme) return this;
    return AppColorScheme(
      isDark: t < 0.5 ? isDark : other.isDark,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      saffron: Color.lerp(saffron, other.saffron, t)!,
      onSaffron: Color.lerp(onSaffron, other.onSaffron, t)!,
      saffronSoft: Color.lerp(saffronSoft, other.saffronSoft, t)!,
      onSaffronSoft: Color.lerp(onSaffronSoft, other.onSaffronSoft, t)!,
      deepSaffron: Color.lerp(deepSaffron, other.deepSaffron, t)!,
      onDeepSaffron: Color.lerp(onDeepSaffron, other.onDeepSaffron, t)!,
      terracotta: Color.lerp(terracotta, other.terracotta, t)!,
      onTerracotta: Color.lerp(onTerracotta, other.onTerracotta, t)!,
      terracottaSoft: Color.lerp(terracottaSoft, other.terracottaSoft, t)!,
      onTerracottaSoft: Color.lerp(onTerracottaSoft, other.onTerracottaSoft, t)!,
      marigold: Color.lerp(marigold, other.marigold, t)!,
      onMarigold: Color.lerp(onMarigold, other.onMarigold, t)!,
      marigoldSoft: Color.lerp(marigoldSoft, other.marigoldSoft, t)!,
      onMarigoldSoft: Color.lerp(onMarigoldSoft, other.onMarigoldSoft, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainer:
          Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      surfaceContainerHigh:
          Color.lerp(surfaceContainerHigh, other.surfaceContainerHigh, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant:
          Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      beadInactive: Color.lerp(beadInactive, other.beadInactive, t)!,
      activeAccentText:
          Color.lerp(activeAccentText, other.activeAccentText, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      ambientShadow: Color.lerp(ambientShadow, other.ambientShadow, t)!,
      tapShadow: Color.lerp(tapShadow, other.tapShadow, t)!,
      playShadow: Color.lerp(playShadow, other.playShadow, t)!,
      glowCenter: Color.lerp(glowCenter, other.glowCenter, t)!,
      glowMid: Color.lerp(glowMid, other.glowMid, t)!,
      glowEdge: Color.lerp(glowEdge, other.glowEdge, t)!,
      playerGlowCenter:
          Color.lerp(playerGlowCenter, other.playerGlowCenter, t)!,
      switchThumb: Color.lerp(switchThumb, other.switchThumb, t)!,
    );
  }
}
