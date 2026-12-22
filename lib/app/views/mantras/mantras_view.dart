import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../viewmodels/jap/jap_bloc.dart';
import '../../viewmodels/jap/jap_event.dart';
import '../../viewmodels/mantras/mantras_bloc.dart';
import '../../viewmodels/mantras/mantras_event.dart';
import '../../viewmodels/mantras/mantras_state.dart';
import '../../widgets/app_pill_button.dart';
import 'widgets/add_custom_mantra_dialog.dart';
import 'widgets/mantra_card.dart';

class MantrasView extends StatelessWidget {
  const MantrasView({super.key});

  void _openCustomDialog(BuildContext context) {
    final bloc = context.read<MantrasBloc>();
    showDialog<void>(
      context: context,
      barrierColor: AppColors.of(context).scrim,
      builder: (_) => AddCustomMantraDialog(
        onSave: (title, note) {
          bloc.add(
            MantrasCustomAdded(devanagariOrTitle: title, note: note),
          );
        },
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
                        onPressed: () => _openCustomDialog(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterLg),
                  // Mantra cards
                  for (int i = 0; i < state.mantras.length; i++) ...[
                    MantraCard(
                      mantra: state.mantras[i],
                      isSelected:
                          state.mantras[i].id == state.selectedMantraId,
                      onPlay: () {
                        Navigator.of(context).pushNamed(
                          AppRoutes.mantraPlayer,
                          arguments: state.mantras[i],
                        );
                      },
                      onSelect: () {
                        final selected = state.mantras[i];
                        context
                            .read<MantrasBloc>()
                            .add(MantrasSelected(selected.id));
                        context
                            .read<JapBloc>()
                            .add(JapMantraChanged(selected));
                      },
                    ),
                    if (i < state.mantras.length - 1)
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
