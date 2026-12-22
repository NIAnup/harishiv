import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/user_settings.dart';
import '../../../widgets/app_segmented_control.dart';
import '../../../widgets/app_surface_card.dart';

/// Appearance & Language card with Light/Dark/System & English/Hindi/Sanskrit.
class AppearanceLanguageCard extends StatelessWidget {
  const AppearanceLanguageCard({
    super.key,
    required this.themeMode,
    required this.language,
    required this.onThemeModeChanged,
    required this.onLanguageChanged,
  });

  final ThemeMode themeMode;
  final AppLanguage language;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ValueChanged<AppLanguage> onLanguageChanged;

  String _themeLabel(ThemeMode mode) => switch (mode) {
        ThemeMode.light => AppStrings.themeLight,
        ThemeMode.dark => AppStrings.themeDark,
        ThemeMode.system => AppStrings.themeSystem,
      };

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
          child: Text(
            AppStrings.appearanceSection,
            style: AppTypography.labelMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.themeLabel,
                style: AppTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXs),
              AppSegmentedControl<ThemeMode>(
                options: const [
                  ThemeMode.light,
                  ThemeMode.dark,
                  ThemeMode.system,
                ],
                selected: themeMode,
                labelBuilder: _themeLabel,
                onSelected: onThemeModeChanged,
                backgroundColor: colors.surface,
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Divider(color: colors.outlineVariant),
              const SizedBox(height: AppSpacing.gutterLg),
              Text(
                AppStrings.languageLabel,
                style: AppTypography.titleMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXs),
              AppSegmentedControl<AppLanguage>(
                options: AppLanguage.values,
                selected: language,
                labelBuilder: (l) => l.label,
                onSelected: onLanguageChanged,
                backgroundColor: colors.surface,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
