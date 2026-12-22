import '../models/user_settings.dart';

abstract class SettingsRepository {
  UserSettings loadSettings();
  void saveSettings(UserSettings settings);
}

/// Sample in-memory implementation matching Stitch Settings defaults.
class SampleSettingsRepository implements SettingsRepository {
  UserSettings _settings = const UserSettings(
    dailyGoalMalas: 5,
    reminderEnabled: true,
    backupInfo: BackupInfo(
      lastBackupLabel: 'Today, 6:15 AM',
      backupSizeLabel: '142 KB',
      accountEmail: 'ananya.sharma@gmail.com',
    ),
  );

  @override
  UserSettings loadSettings() => _settings;

  @override
  void saveSettings(UserSettings settings) {
    _settings = settings;
  }
}
