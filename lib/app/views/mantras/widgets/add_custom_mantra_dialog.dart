import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../widgets/app_pill_button.dart';

/// Modal dialog allowing the user to add a custom mantra for daily jap.
class AddCustomMantraDialog extends StatefulWidget {
  const AddCustomMantraDialog({
    super.key,
    required this.onSave,
  });

  final void Function(String devanagariOrTitle, String note) onSave;

  @override
  State<AddCustomMantraDialog> createState() => _AddCustomMantraDialogState();
}

class _AddCustomMantraDialogState extends State<AddCustomMantraDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSave(
      _titleController.text.trim(),
      _noteController.text.trim(),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Dialog(
      backgroundColor: colors.isDark ? colors.surfaceContainer : colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.brLg),
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppSpacing.modalMaxWidth,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.gutterXl),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.addCustomTitle,
                  style: AppTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  AppStrings.inputDevanagariLabel,
                  style: AppTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _titleController,
                  style: AppTypography.bodyLg.copyWith(
                    fontFamily: AppTypography.devanagariLg.fontFamily,
                    color: colors.onSurface,
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.inputDevanagariHint,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a mantra';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  AppStrings.inputMeaningLabel,
                  style: AppTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _noteController,
                  style: AppTypography.bodyMd.copyWith(
                    color: colors.onSurface,
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.inputMeaningHint,
                  ),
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
                        label: AppStrings.saveMantra,
                        variant: AppPillVariant.primary,
                        onPressed: _submit,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
