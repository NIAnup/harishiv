import 'package:shared_preferences/shared_preferences.dart';

/// Service interface for offline key-value persistence.
abstract class StorageService {
  Future<void> writeString(String key, String value);
  Future<String?> readString(String key);
  Future<void> delete(String key);
}

/// Production SharedPreferences-backed implementation.
class SharedPrefsStorageService implements StorageService {
  SharedPrefsStorageService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  @override
  Future<void> writeString(String key, String value) async {
    final prefs = await _instance();
    await prefs.setString(key, value);
  }

  @override
  Future<String?> readString(String key) async {
    final prefs = await _instance();
    return prefs.getString(key);
  }

  @override
  Future<void> delete(String key) async {
    final prefs = await _instance();
    await prefs.remove(key);
  }
}
