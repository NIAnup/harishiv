import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/devanagari_converter.dart';
import '../../../models/mantra.dart';
import '../../../services/local_audio_file_service.dart';
import '../../../widgets/app_pill_button.dart';

/// Modal dialog for creating or editing a custom mantra with optional local audio.
class AddCustomMantraDialog extends StatefulWidget {
  const AddCustomMantraDialog({
    super.key,
    this.existingMantra,
    required this.onPickAudio,
    required this.onSave,
  });

  final Mantra? existingMantra;
  final Future<PickedAudioFile?> Function() onPickAudio;
  final void Function({
    required String title,
    required String mantraText,
    String? transliteration,
    String? meaning,
    String? sourceAudioPath,
    String? audioFileName,
    bool removeAudio,
  }) onSave;

  @override
  State<AddCustomMantraDialog> createState() => _AddCustomMantraDialogState();
}

class _AddCustomMantraDialogState extends State<AddCustomMantraDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _textController;
  late final TextEditingController _translitController;
  late final TextEditingController _meaningController;

  String? _pickedPath;
  String? _displayAudioName;
  bool _removeExistingAudio = false;
  bool _pickingAudio = false;
  String? _audioError;
  String _hindiTitlePreview = '';
  String _hindiTextPreview = '';

  bool get _isEditing => widget.existingMantra != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingMantra;
    final initialTitle = existing?.title ?? '';
    _titleController = TextEditingController(text: initialTitle);
    _titleController.addListener(_updateTitlePreview);
    _updateTitlePreview();
    _textController = TextEditingController(
      text: existing?.displayPlayerDevanagari ?? '',
    );
    _textController.addListener(_updateTextPreview);
    _updateTextPreview();
    _translitController = TextEditingController(
      text: existing?.transliteration ?? '',
    );
    _meaningController = TextEditingController(
      text: existing?.meaning ?? '',
    );
    if (existing != null && existing.hasLocalAudio) {
      _displayAudioName = existing.localAudioName ?? AppStrings.audioSavedBadge;
    }
  }

  void _updateTitlePreview() {
    final raw = _titleController.text;
    final next = DevanagariConverter.hasLatin(raw)
        ? DevanagariConverter.toHindi(raw)
        : '';
    if (next != _hindiTitlePreview && mounted) {
      setState(() => _hindiTitlePreview = next);
    }
  }

  void _updateTextPreview() {
    final raw = _textController.text;
    final next = DevanagariConverter.hasLatin(raw)
        ? DevanagariConverter.toHindi(raw)
        : '';
    if (next != _hindiTextPreview && mounted) {
      setState(() => _hindiTextPreview = next);
    }
  }

  @override
  void dispose() {
    _titleController.removeListener(_updateTitlePreview);
    _textController.removeListener(_updateTextPreview);
    _titleController.dispose();
    _textController.dispose();
    _translitController.dispose();
    _meaningController.dispose();
    super.dispose();
  }

  Future<void> _pickAudio() async {
    setState(() {
      _pickingAudio = true;
      _audioError = null;
    });
    try {
      final picked = await widget.onPickAudio();
      if (!mounted) return;
      if (picked != null) {
        setState(() {
          _pickedPath = picked.path;
          _displayAudioName = picked.name;
          _removeExistingAudio = false;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _audioError = AppStrings.audioPickError;
      });
    } finally {
      if (mounted) {
        setState(() => _pickingAudio = false);
      }
    }
  }

  void _clearAudio() {
    setState(() {
      _pickedPath = null;
      _displayAudioName = null;
      _removeExistingAudio = true;
      _audioError = null;
    });
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final hindiTitle = DevanagariConverter.toHindi(_titleController.text);
    final hindiText = DevanagariConverter.toHindi(_textController.text);
    _titleController.text = hindiTitle;
    _textController.text = hindiText;
    widget.onSave(
      title: hindiTitle,
      mantraText: hindiText,
      transliteration: _translitController.text.trim(),
      meaning: _meaningController.text.trim(),
      sourceAudioPath: _pickedPath,
      audioFileName: _pickedPath != null ? _displayAudioName : null,
      removeAudio: _removeExistingAudio,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Dialog(
      backgroundColor: colors.isDark ? colors.surfaceContainer : colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.brLg),
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageMargin,
        vertical: AppSpacing.gutterXl,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.modalMaxWidth),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.gutterXl),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isEditing
                      ? AppStrings.editCustomTitle
                      : AppStrings.addCustomTitle,
                  style: AppTypography.headlineMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                _FieldLabel(AppStrings.inputTitleLabel),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  style: AppTypography.devanagariMd.copyWith(
                    color: colors.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: AppStrings.inputTitleHint,
                    hintStyle: AppTypography.devanagariMd.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  validator: (value) {
                    if (value == null ||
                        DevanagariConverter.toHindi(value).isEmpty) {
                      return AppStrings.inputTitleRequired;
                    }
                    return null;
                  },
                ),
                if (_hindiTitlePreview.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.gutterXs),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMd,
                      vertical: AppSpacing.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.isDark
                          ? colors.surface
                          : colors.surfaceContainer,
                      borderRadius: AppRadius.brSm,
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: AppTypography.labelSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                        children: [
                          const TextSpan(text: AppStrings.inputTitleHindiNote),
                          TextSpan(
                            text: _hindiTitlePreview,
                            style: AppTypography.devanagariMd.copyWith(
                              color: colors.activeAccentText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.gutterMd),
                _FieldLabel(AppStrings.inputMantraTextLabel),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _textController,
                  minLines: 2,
                  maxLines: 5,
                  style: AppTypography.bodyLg.copyWith(
                    fontFamily: AppTypography.devanagariLg.fontFamily,
                    color: colors.onSurface,
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.inputDevanagariHint,
                  ),
                  validator: (value) {
                    if (value == null ||
                        DevanagariConverter.toHindi(value).isEmpty) {
                      return AppStrings.inputMantraRequired;
                    }
                    return null;
                  },
                ),
                if (_hindiTextPreview.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.gutterXs),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMd,
                      vertical: AppSpacing.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.isDark
                          ? colors.surface
                          : colors.surfaceContainer,
                      borderRadius: AppRadius.brSm,
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: AppTypography.labelSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                        children: [
                          const TextSpan(text: AppStrings.inputTitleHindiNote),
                          TextSpan(
                            text: _hindiTextPreview,
                            style: AppTypography.devanagariMd.copyWith(
                              color: colors.activeAccentText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.gutterMd),
                _FieldLabel(AppStrings.inputTranslitLabel),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _translitController,
                  minLines: 1,
                  maxLines: 3,
                  style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
                  decoration: const InputDecoration(
                    hintText: AppStrings.inputTranslitHint,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                _FieldLabel(AppStrings.inputMeaningLabel),
                const SizedBox(height: AppSpacing.gutterXs),
                TextFormField(
                  controller: _meaningController,
                  minLines: 1,
                  maxLines: 3,
                  style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
                  decoration: const InputDecoration(
                    hintText: AppStrings.inputMeaningHint,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                _FieldLabel(AppStrings.inputAudioLabel),
                const SizedBox(height: AppSpacing.gutterXs),
                if (_displayAudioName == null)
                  AppPillButton(
                    label: _pickingAudio
                        ? 'Opening...'
                        : AppStrings.chooseAudioFile,
                    icon: Icons.upload_file_outlined,
                    variant: AppPillVariant.secondary,
                    horizontalPadding: AppSpacing.gutterLg,
                    expand: true,
                    onPressed: _pickingAudio ? () {} : _pickAudio,
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.gutterMd),
                    decoration: BoxDecoration(
                      color: colors.isDark
                          ? colors.surface
                          : colors.surfaceContainer,
                      borderRadius: AppRadius.brMd,
                      border: Border.all(
                        color: colors.outlineVariant,
                        width: AppSpacing.borderThin,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.music_note_rounded,
                              size: AppSpacing.iconMd,
                              color: colors.activeAccentText,
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Expanded(
                              child: Text(
                                _displayAudioName!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.labelMd.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Wrap(
                          spacing: AppSpacing.gutterSm,
                          runSpacing: AppSpacing.gutterXs,
                          children: [
                            AppPillButton(
                              label: AppStrings.changeAudio,
                              variant: AppPillVariant.secondary,
                              horizontalPadding: AppSpacing.gutterMd,
                              onPressed: _pickingAudio ? () {} : _pickAudio,
                            ),
                            AppPillButton(
                              label: AppStrings.removeAudio,
                              variant: AppPillVariant.softSurface,
                              horizontalPadding: AppSpacing.gutterMd,
                              onPressed: _clearAudio,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: AppSpacing.gutterXs),
                Text(
                  _audioError ?? AppStrings.inputAudioHint,
                  style: AppTypography.labelSm.copyWith(
                    color: _audioError != null
                        ? colors.error
                        : colors.onSurfaceVariant,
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
                        label: _isEditing
                            ? AppStrings.saveChanges
                            : AppStrings.saveMantra,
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

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Text(
      text,
      style: AppTypography.labelSm.copyWith(
        color: colors.onSurfaceVariant,
      ),
    );
  }
}
