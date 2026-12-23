import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../models/mantra.dart';
import '../../repositories/mantra_repository.dart';
import '../../viewmodels/mantras/mantras_bloc.dart';
import '../../viewmodels/mantras/mantras_event.dart';
import '../../viewmodels/mantras/mantras_state.dart';
import '../../widgets/app_pill_button.dart';
import '../../widgets/app_surface_card.dart';
import 'widgets/add_custom_mantra_dialog.dart';
import 'widgets/delete_mantra_dialog.dart';
import 'widgets/mantra_card.dart';

class MantrasView extends StatelessWidget {
  const MantrasView({super.key});

  void _openAddDialog(BuildContext context) {
    final bloc = context.read<MantrasBloc>();
    final repo = context.read<MantraRepository>();
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => AddCustomMantraDialog(
        onPickAudio: repo.pickAudioFile,
        onSave: ({
          required String title,
          required String mantraText,
          String? transliteration,
          String? meaning,
          String? sourceAudioPath,
          String? audioFileName,
          bool removeAudio = false,
        }) {
          bloc.add(
            MantrasCustomAdded(
              title: title,
              mantraText: mantraText,
              transliteration: transliteration,
              meaning: meaning,
              sourceAudioPath: sourceAudioPath,
              audioFileName: audioFileName,
            ),
          );
        },
      ),
    );
  }

  void _openEditDialog(BuildContext context, Mantra mantra) {
    final bloc = context.read<MantrasBloc>();
    final repo = context.read<MantraRepository>();
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => AddCustomMantraDialog(
        existingMantra: mantra,
        onPickAudio: repo.pickAudioFile,
        onSave: ({
          required String title,
          required String mantraText,
          String? transliteration,
          String? meaning,
          String? sourceAudioPath,
          String? audioFileName,
          bool removeAudio = false,
        }) {
          bloc.add(
            MantrasCustomUpdated(
              id: mantra.id,
              title: title,
              mantraText: mantraText,
              transliteration: transliteration,
              meaning: meaning,
              sourceAudioPath: sourceAudioPath,
              audioFileName: audioFileName,
              removeAudio: removeAudio,
            ),
          );
        },
      ),
    );
  }

  void _openDeleteDialog(BuildContext context, Mantra mantra) {
    final bloc = context.read<MantrasBloc>();
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => DeleteMantraDialog(
        mantraTitle: mantra.displayTitle,
        onConfirm: () => bloc.add(MantrasCustomDeleted(mantra.id)),
      ),
    );
  }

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
          child: BlocBuilder<MantrasBloc, MantrasState>(
            builder: (context, state) {
              final builtIn = state.builtInMantras;
              final custom = state.customMantras;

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
                              AppStrings.mantrasTitle,
                              style: AppTypography.headlineLg.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              AppStrings.mantrasSubtitle,
                              style: AppTypography.bodyMd.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      AppPillButton(
                        label: AppStrings.customButton,
                        icon: Icons.add_rounded,
                        variant: AppPillVariant.softSurface,
                        horizontalPadding: AppSpacing.gutterMd,
                        onPressed: () => _openAddDialog(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),

                  // Built-in mantras section
                  _SectionHeading(AppStrings.builtInMantrasSection),
                  const SizedBox(height: AppSpacing.gutterSm),
                  for (int i = 0; i < builtIn.length; i++) ...[
                    MantraCard(
                      mantra: builtIn[i],
                      isSelected: builtIn[i].id == state.selectedMantraId,
                      onPlay: () => Navigator.of(context).pushNamed(
                        AppRoutes.mantraPlayer,
                        arguments: builtIn[i],
                      ),
                      onSelect: () => context
                          .read<MantrasBloc>()
                          .add(MantrasSelected(builtIn[i].id)),
                    ),
                    if (i < builtIn.length - 1)
                      const SizedBox(height: AppSpacing.gutterMd),
                  ],

                  const SizedBox(height: AppSpacing.gutterXl),

                  // My mantras section
                  _SectionHeading(AppStrings.myMantrasSection),
                  const SizedBox(height: AppSpacing.gutterSm),
                  if (custom.isEmpty)
                    AppSurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.emptyCustomMantras,
                            style: AppTypography.bodyMd.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          AppPillButton(
                            label: AppStrings.addFirstMantra,
                            icon: Icons.add_rounded,
                            variant: AppPillVariant.secondary,
                            horizontalPadding: AppSpacing.gutterLg,
                            onPressed: () => _openAddDialog(context),
                          ),
                        ],
                      ),
                    )
                  else
                    for (int i = 0; i < custom.length; i++) ...[
                      MantraCard(
                        mantra: custom[i],
                        isSelected: custom[i].id == state.selectedMantraId,
                        onPlay: () => Navigator.of(context).pushNamed(
                          AppRoutes.mantraPlayer,
                          arguments: custom[i],
                        ),
                        onSelect: () => context
                            .read<MantrasBloc>()
                            .add(MantrasSelected(custom[i].id)),
                        onEdit: () => _openEditDialog(context, custom[i]),
                        onDelete: () => _openDeleteDialog(context, custom[i]),
                      ),
                      if (i < custom.length - 1)
                        const SizedBox(height: AppSpacing.gutterMd),
                    ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs),
      child: Text(
        text,
        style: AppTypography.labelMd.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
