import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/number_formatter.dart';
import '../../viewmodels/mantras/mantras_bloc.dart';
import '../../viewmodels/progress/progress_bloc.dart';
import '../../viewmodels/progress/progress_event.dart';
import '../../viewmodels/progress/progress_state.dart';
import '../../widgets/app_icon_button.dart';
import '../../widgets/app_pill_button.dart';
import '../../widgets/app_surface_card.dart';

/// Daily Chanting Log screen reached from Progress's "Daily chanting log" card.
class DailyLogView extends StatelessWidget {
  const DailyLogView({super.key});

  void _openAddOfflineDialog(BuildContext context) {
    final progressBloc = context.read<ProgressBloc>();
    final mantras = context.read<MantrasBloc>().state.mantras;
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => _AddOfflineDialog(
        mantraTitles: mantras
            .map((m) => (m.title.isNotEmpty ? m.title : m.devanagari, m.devanagari))
            .toList(),
        onSave: (title, devanagari, malas) {
          progressBloc.add(
            ProgressOfflineEntryAdded(
              mantraTitle: title,
              mantraDevanagari: devanagari,
              malas: malas,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final today = DateTime(2026, 12, 22);

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.mobileMaxWidth,
            ),
            child: BlocBuilder<ProgressBloc, ProgressState>(
              builder: (context, state) {
                final entries = state.summary.entries;
                return ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageMargin,
                    AppSpacing.gutterXl,
                    AppSpacing.pageMargin,
                    AppSpacing.gutterXl,
                  ),
                  children: [
                    Row(
                      children: [
                        AppIconButton(
                          icon: Icons.arrow_back_rounded,
                          semanticLabel: AppStrings.a11yBackToProgress,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            AppStrings.dailyLogTitle,
                            style: AppTypography.headlineMd.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        AppPillButton(
                          label: AppStrings.addOfflineChants,
                          icon: Icons.add_rounded,
                          variant: AppPillVariant.softSurface,
                          horizontalPadding: AppSpacing.gutterMd,
                          onPressed: () => _openAddOfflineDialog(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                    if (entries.isEmpty)
                      AppSurfaceCard(
                        child: Text(
                          AppStrings.noSessionsYet,
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      for (int i = 0; i < entries.length; i++) ...[
                        AppSurfaceCard(
                          padding: const EdgeInsets.all(AppSpacing.gutterLg),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      DateFormatter.relativeDayLabel(
                                        entries[i].date,
                                        today,
                                      ),
                                      style: AppTypography.labelSm.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterXs),
                                    Text(
                                      entries[i].mantraDevanagari,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.titleMd.copyWith(
                                        fontFamily:
                                            AppTypography.devanagariLg.fontFamily,
                                        color: colors.onSurface,
                                      ),
                                    ),
                                    Text(
                                      entries[i].mantraTitle,
                                      style: AppTypography.bodyMd.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterMd),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    NumberFormatter.withCommas(
                                      entries[i].chants,
                                    ),
                                    style: AppTypography.headlineMd.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    NumberFormatter.malasLabel(
                                      entries[i].malas,
                                    ),
                                    style: AppTypography.labelSm.copyWith(
                                      color: colors.onSurfaceVariant,
                                      fontFeatures:
                                          AppTypography.tabularFigures,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (i < entries.length - 1)
                          const SizedBox(height: AppSpacing.gutterMd),
                      ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _AddOfflineDialog extends StatefulWidget {
  const _AddOfflineDialog({
    required this.mantraTitles,
    required this.onSave,
  });

  final List<(String title, String devanagari)> mantraTitles;
  final void Function(String title, String devanagari, int malas) onSave;

  @override
  State<_AddOfflineDialog> createState() => _AddOfflineDialogState();
}

class _AddOfflineDialogState extends State<_AddOfflineDialog> {
  int _selectedIndex = 1;
  int _malas = 1;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final safeIndex = _selectedIndex.clamp(0, widget.mantraTitles.length - 1);
    final selected = widget.mantraTitles[safeIndex];

    return Dialog(
      backgroundColor: colors.isDark ? colors.surfaceContainer : colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.brLg),
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.modalMaxWidth),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterXl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.addOfflineTitle,
                style: AppTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              DropdownButtonFormField<int>(
                value: safeIndex,
                decoration: const InputDecoration(),
                dropdownColor:
                    colors.isDark ? colors.surfaceContainer : colors.surface,
                items: List.generate(widget.mantraTitles.length, (i) {
                  return DropdownMenuItem(
                    value: i,
                    child: Text(
                      widget.mantraTitles[i].$1,
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  );
                }),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedIndex = v);
                },
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text(
                AppStrings.offlineMalaHint,
                style: AppTypography.labelSm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    NumberFormatter.chantsAndMalas(_malas * 108, _malas),
                    style: AppTypography.bodyLg.copyWith(
                      color: colors.onSurface,
                      fontFeatures: AppTypography.tabularFigures,
                    ),
                  ),
                  Row(
                    children: [
                      AppIconButton(
                        icon: Icons.remove_rounded,
                        semanticLabel: AppStrings.a11yGoalMinus,
                        borderColor: colors.outlineVariant,
                        onPressed: () {
                          if (_malas > 1) setState(() => _malas -= 1);
                        },
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      AppIconButton(
                        icon: Icons.add_rounded,
                        semanticLabel: AppStrings.a11yGoalPlus,
                        borderColor: colors.outlineVariant,
                        onPressed: () {
                          if (_malas < 21) setState(() => _malas += 1);
                        },
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AppSpacing.gutterSm,
                  runSpacing: AppSpacing.gutterSm,
                  children: [
                    AppPillButton(
                      label: AppStrings.cancel,
                      variant: AppPillVariant.softSurface,
                      horizontalPadding: AppSpacing.gutterLg,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    AppPillButton(
                      label: AppStrings.saveChants,
                      variant: AppPillVariant.primary,
                      onPressed: () {
                        widget.onSave(selected.$1, selected.$2, _malas);
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
