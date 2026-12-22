import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../viewmodels/jap/jap_bloc.dart';
import '../../viewmodels/jap/jap_event.dart';
import '../../viewmodels/settings/settings_bloc.dart';
import '../../viewmodels/settings/settings_event.dart';
import '../../viewmodels/settings/settings_state.dart';
import '../../widgets/devotional_icons.dart';
import 'widgets/appearance_language_card.dart';
import 'widgets/drive_backup_card.dart';
import 'widgets/practice_settings_card.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.mobileMaxWidth,
          ),
          child: BlocConsumer<SettingsBloc, SettingsState>(
            listenWhen: (prev, curr) =>
                prev.settings.dailyGoalChants !=
                    curr.settings.dailyGoalChants ||
                prev.statusNotice != curr.statusNotice,
            listener: (context, state) {
              context
                  .read<JapBloc>()
                  .add(JapDailyGoalUpdated(state.settings.dailyGoalChants));
              final notice = state.statusNotice;
              if (notice != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(notice),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                context
                    .read<SettingsBloc>()
                    .add(const SettingsNoticeCleared());
              }
            },
            builder: (context, state) {
              final settings = state.settings;
              final bloc = context.read<SettingsBloc>();

              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  AppSpacing.gutterXl,
                  AppSpacing.pageMargin,
                  AppSpacing.gutterXl,
                ),
                children: [
                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.settingsTitle,
                              style: AppTypography.headlineLg.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              AppStrings.settingsSubtitle,
                              style: AppTypography.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Container(
                        width: AppSpacing.badgeSize,
                        height: AppSpacing.badgeSize,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainer,
                          borderRadius: AppRadius.brFull,
                        ),
                        child: Center(
                          child: LotusLineIcon(
                            color: colors.activeAccentText,
                            size: AppSpacing.iconLg,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  DriveBackupCard(
                    backupInfo: settings.backupInfo,
                    onBackupNow: () =>
                        bloc.add(const SettingsBackupNowRequested()),
                    onRestore: () => bloc.add(const SettingsRestoreRequested()),
                    onFrequencyChanged: (freq) =>
                        bloc.add(SettingsAutoBackupChanged(freq)),
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  PracticeSettingsCard(
                    dailyGoalMalas: settings.dailyGoalMalas,
                    reminderEnabled: settings.reminderEnabled,
                    onDecreaseGoal: () =>
                        bloc.add(const SettingsDailyGoalDecreased()),
                    onIncreaseGoal: () =>
                        bloc.add(const SettingsDailyGoalIncreased()),
                    onToggleReminder: () =>
                        bloc.add(const SettingsReminderToggled()),
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  AppearanceLanguageCard(
                    themeMode: settings.themeMode,
                    language: settings.language,
                    onThemeModeChanged: (mode) =>
                        bloc.add(SettingsThemeModeChanged(mode)),
                    onLanguageChanged: (lang) =>
                        bloc.add(SettingsLanguageChanged(lang)),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
