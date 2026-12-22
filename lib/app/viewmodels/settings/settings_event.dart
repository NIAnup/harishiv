import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../models/user_settings.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

final class SettingsBackupNowRequested extends SettingsEvent {
  const SettingsBackupNowRequested();
}

final class SettingsRestoreRequested extends SettingsEvent {
  const SettingsRestoreRequested();
}

final class SettingsAutoBackupChanged extends SettingsEvent {
  const SettingsAutoBackupChanged(this.frequency);
  final AutoBackupFrequency frequency;

  @override
  List<Object?> get props => [frequency];
}

final class SettingsDailyGoalDecreased extends SettingsEvent {
  const SettingsDailyGoalDecreased();
}

final class SettingsDailyGoalIncreased extends SettingsEvent {
  const SettingsDailyGoalIncreased();
}

final class SettingsReminderToggled extends SettingsEvent {
  const SettingsReminderToggled();
}

final class SettingsThemeModeChanged extends SettingsEvent {
  const SettingsThemeModeChanged(this.themeMode);
  final ThemeMode themeMode;

  @override
  List<Object?> get props => [themeMode];
}

final class SettingsLanguageChanged extends SettingsEvent {
  const SettingsLanguageChanged(this.language);
  final AppLanguage language;

  @override
  List<Object?> get props => [language];
}

final class SettingsNoticeCleared extends SettingsEvent {
  const SettingsNoticeCleared();
}
