/// Empty service interface for private Google Drive backup & restore.
abstract class DriveService {
  Future<void> uploadBackup(String payload);
  Future<String?> restoreLatestBackup();
}
