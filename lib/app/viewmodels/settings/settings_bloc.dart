import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_strings.dart';
import '../../repositories/backup_repository.dart';
import '../../repositories/settings_repository.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required SettingsRepository settingsRepository,
    required BackupRepository backupRepository,
  })  : _settingsRepository = settingsRepository,
        _backupRepository = backupRepository,
        super(SettingsState(settings: settingsRepository.loadSettings())) {
    on<SettingsBackupNowRequested>(_onBackupNow);
    on<SettingsRestoreRequested>(_onRestore);
    on<SettingsAutoBackupChanged>(_onAutoBackupChanged);
    on<SettingsDailyGoalDecreased>(_onDailyGoalDecreased);
    on<SettingsDailyGoalIncreased>(_onDailyGoalIncreased);
    on<SettingsReminderToggled>(_onReminderToggled);
    on<SettingsThemeModeChanged>(_onThemeModeChanged);
    on<SettingsLanguageChanged>(_onLanguageChanged);
    on<SettingsNoticeCleared>(_onNoticeCleared);
  }

  final SettingsRepository _settingsRepository;
  final BackupRepository _backupRepository;

  static const int minDailyMalas = 1;
  static const int maxDailyMalas = 21;

  Future<void> _onBackupNow(
    SettingsBackupNowRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final updatedBackup =
        await _backupRepository.backupNow(state.settings.backupInfo);
    final updated = state.settings.copyWith(backupInfo: updatedBackup);
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated, clearNotice: true));
  }

  Future<void> _onRestore(
    SettingsRestoreRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final restored =
        await _backupRepository.restoreLatest(state.settings.backupInfo);
    final updated = state.settings.copyWith(backupInfo: restored);
    _settingsRepository.saveSettings(updated);
    emit(
      state.copyWith(
        settings: updated,
        statusNotice: AppStrings.restoreMessage,
      ),
    );
  }

  void _onAutoBackupChanged(
    SettingsAutoBackupChanged event,
    Emitter<SettingsState> emit,
  ) {
    final updated = state.settings.copyWith(
      backupInfo: state.settings.backupInfo.copyWith(
        autoBackupFrequency: event.frequency,
      ),
    );
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onDailyGoalDecreased(
    SettingsDailyGoalDecreased event,
    Emitter<SettingsState> emit,
  ) {
    if (state.settings.dailyGoalMalas <= minDailyMalas) return;
    final updated = state.settings.copyWith(
      dailyGoalMalas: state.settings.dailyGoalMalas - 1,
    );
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onDailyGoalIncreased(
    SettingsDailyGoalIncreased event,
    Emitter<SettingsState> emit,
  ) {
    if (state.settings.dailyGoalMalas >= maxDailyMalas) return;
    final updated = state.settings.copyWith(
      dailyGoalMalas: state.settings.dailyGoalMalas + 1,
    );
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onReminderToggled(
    SettingsReminderToggled event,
    Emitter<SettingsState> emit,
  ) {
    final updated = state.settings.copyWith(
      reminderEnabled: !state.settings.reminderEnabled,
    );
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onThemeModeChanged(
    SettingsThemeModeChanged event,
    Emitter<SettingsState> emit,
  ) {
    final updated = state.settings.copyWith(themeMode: event.themeMode);
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onLanguageChanged(
    SettingsLanguageChanged event,
    Emitter<SettingsState> emit,
  ) {
    final updated = state.settings.copyWith(language: event.language);
    _settingsRepository.saveSettings(updated);
    emit(state.copyWith(settings: updated));
  }

  void _onNoticeCleared(
    SettingsNoticeCleared event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(clearNotice: true));
  }
}
