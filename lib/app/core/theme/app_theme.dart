import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds complete Material 3 light and dark themes from DESIGN.md tokens.
class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(AppColorScheme.light);

  static ThemeData dark() => _build(AppColorScheme.dark);

  static ThemeData _build(AppColorScheme c) {
    final brightness = c.isDark ? Brightness.dark : Brightness.light;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.saffronSoft,
      onPrimaryContainer: c.onSaffronSoft,
      secondary: c.saffron,
      onSecondary: c.onSaffron,
      secondaryContainer: c.terracottaSoft,
      onSecondaryContainer: c.onTerracottaSoft,
      tertiary: c.marigold,
      onTertiary: c.onMarigold,
      tertiaryContainer: c.marigoldSoft,
      onTertiaryContainer: c.onMarigoldSoft,
      error: c.error,
      onError: c.onError,
      surface: c.surface,
      onSurface: c.onSurface,
      surfaceContainerHighest: c.surfaceContainerHigh,
      surfaceContainerHigh: c.surfaceContainerHigh,
      surfaceContainer: c.surfaceContainer,
      onSurfaceVariant: c.onSurfaceVariant,
      outline: c.outline,
      outlineVariant: c.outlineVariant,
    );

    final textTheme = AppTypography.buildTextTheme(
      c.onSurface,
      c.onSurfaceVariant,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: c.surface,
      textTheme: textTheme,
      extensions: [c],
      splashFactory: InkRipple.splashFactory,
      dividerTheme: DividerThemeData(
        color: c.outlineVariant,
        thickness: AppSpacing.borderThin,
        space: AppSpacing.borderThin,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.isDark ? c.surfaceContainer : c.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.brLg),
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.isDark ? c.surface : c.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterMd,
          vertical: AppSpacing.gutterSm,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: c.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: c.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: c.saffron, width: 1.5),
        ),
        hintStyle: AppTypography.bodyMd.copyWith(color: c.onSurfaceVariant),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        foregroundColor: c.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle:
            c.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      ),
    );
  }
}
