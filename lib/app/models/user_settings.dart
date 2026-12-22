import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum AutoBackupFrequency {
  daily('Daily'),
  weekly('Weekly'),
  monthly('Monthly'),
  off('Off');

  const AutoBackupFrequency(this.label);
  final String label;
}

enum AppLanguage {
  english('English'),
  hindi('हिन्दी'),
  sanskrit('संस्कृतम्');

  const AppLanguage(this.label);
  final String label;
}

class BackupInfo extends Equatable {
  const BackupInfo({
    required this.lastBackupLabel,
    required this.backupSizeLabel,
    required this.accountEmail,
    this.autoBackupFrequency = AutoBackupFrequency.daily,
  });

  final String lastBackupLabel;
  final String backupSizeLabel;
  final String accountEmail;
  final AutoBackupFrequency autoBackupFrequency;

  BackupInfo copyWith({
    String? lastBackupLabel,
    String? backupSizeLabel,
    String? accountEmail,
    AutoBackupFrequency? autoBackupFrequency,
  }) {
    return BackupInfo(
      lastBackupLabel: lastBackupLabel ?? this.lastBackupLabel,
      backupSizeLabel: backupSizeLabel ?? this.backupSizeLabel,
      accountEmail: accountEmail ?? this.accountEmail,
      autoBackupFrequency: autoBackupFrequency ?? this.autoBackupFrequency,
    );
  }

  @override
  List<Object?> get props => [
        lastBackupLabel,
        backupSizeLabel,
        accountEmail,
        autoBackupFrequency,
      ];
}

class UserSettings extends Equatable {
  const UserSettings({
    this.dailyGoalMalas = 5,
    this.reminderEnabled = true,
    this.themeMode = ThemeMode.light,
    this.language = AppLanguage.english,
    required this.backupInfo,
  });

  final int dailyGoalMalas;
  final bool reminderEnabled;
  final ThemeMode themeMode;
  final AppLanguage language;
  final BackupInfo backupInfo;

  int get dailyGoalChants => dailyGoalMalas * 108;

  UserSettings copyWith({
    int? dailyGoalMalas,
    bool? reminderEnabled,
    ThemeMode? themeMode,
    AppLanguage? language,
    BackupInfo? backupInfo,
  }) {
    return UserSettings(
      dailyGoalMalas: dailyGoalMalas ?? this.dailyGoalMalas,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      backupInfo: backupInfo ?? this.backupInfo,
    );
  }

  @override
  List<Object?> get props => [
        dailyGoalMalas,
        reminderEnabled,
        themeMode,
        language,
        backupInfo,
      ];
}
