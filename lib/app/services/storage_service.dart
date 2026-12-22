/// Empty service interface for local persistence (SharedPreferences / SQLite).
abstract class StorageService {
  Future<void> writeString(String key, String value);
  Future<String?> readString(String key);
  Future<void> delete(String key);
}
