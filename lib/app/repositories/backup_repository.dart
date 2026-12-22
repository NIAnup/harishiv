import '../models/user_settings.dart';

abstract class BackupRepository {
  Future<BackupInfo> backupNow(BackupInfo current);
  Future<BackupInfo> restoreLatest(BackupInfo current);
}

/// Sample implementation simulating a peaceful backup without external auth.
class SampleBackupRepository implements BackupRepository {
  @override
  Future<BackupInfo> backupNow(BackupInfo current) async {
    return current.copyWith(
      lastBackupLabel: 'Just now',
      backupSizeLabel: '144 KB',
    );
  }

  @override
  Future<BackupInfo> restoreLatest(BackupInfo current) async {
    return current;
  }
}
