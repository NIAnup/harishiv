import 'dart:convert';

import '../core/constants/mantra_data.dart';
import '../core/utils/devanagari_converter.dart';
import '../models/mantra.dart';
import '../services/local_audio_file_service.dart';
import '../services/storage_service.dart';

abstract class MantraRepository {
  List<Mantra> getMantras();
  String getSelectedMantraId();
  Future<void> load();
  Future<void> selectMantra(String id);
  Future<PickedAudioFile?> pickAudioFile();
  Future<Mantra> addCustomMantra({
    required String title,
    required String mantraText,
    String? transliteration,
    String? meaning,
    String? sourceAudioPath,
    String? audioFileName,
  });
  Future<Mantra> updateCustomMantra({
    required String id,
    required String title,
    required String mantraText,
    String? transliteration,
    String? meaning,
    String? sourceAudioPath,
    String? audioFileName,
    bool removeAudio = false,
  });

  /// Deletes a custom mantra locally (and its copied audio file) without
  /// touching past chanting logs. Returns fallback active mantra ID.
  Future<String> deleteCustomMantra(String id);
}

/// Offline-first repository combining immutable built-in mantras with
/// persisted custom mantras, uploaded local audio files, and selected ID.
class LocalMantraRepository implements MantraRepository {
  LocalMantraRepository({
    required StorageService storageService,
    LocalAudioFileService? audioFileService,
  })  : _storage = storageService,
        _audioFiles = audioFileService ?? DeviceLocalAudioFileService();

  static const String customMantrasKey = 'naam_jap_custom_mantras_v1';
  static const String selectedMantraKey = 'naam_jap_selected_mantra_id_v1';

  final StorageService _storage;
  final LocalAudioFileService _audioFiles;
  final List<Mantra> _customMantras = [];
  String _selectedId = MantraData.defaultMantraId;

  @override
  Future<void> load() async {
    final rawCustom = await _storage.readString(customMantrasKey);
    _customMantras.clear();
    if (rawCustom != null && rawCustom.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawCustom);
        if (decoded is List) {
          for (final item in decoded) {
            if (item is Map<String, dynamic>) {
              final mantra = Mantra.fromJson(item);
              if (mantra.id.isNotEmpty && mantra.devanagari.trim().isNotEmpty) {
                final hindiTitle = DevanagariConverter.toHindi(mantra.title);
                final hindiText =
                    DevanagariConverter.toHindi(mantra.devanagari);
                final hindiPlayerText = mantra.playerDevanagari != null
                    ? DevanagariConverter.toHindi(mantra.playerDevanagari!)
                    : hindiText;
                _customMantras.add(
                  mantra.copyWith(
                    title: hindiTitle,
                    devanagari: hindiText,
                    playerDevanagari: hindiPlayerText,
                    isCustom: true,
                  ),
                );
              }
            }
          }
        }
      } catch (_) {
        _customMantras.clear();
      }
    }

    final savedSelected = await _storage.readString(selectedMantraKey);
    final all = getMantras();
    if (savedSelected != null && all.any((m) => m.id == savedSelected)) {
      _selectedId = savedSelected;
    } else {
      _selectedId = MantraData.defaultMantraId;
    }
  }

  @override
  List<Mantra> getMantras() => List.unmodifiable([
        ...MantraData.initialMantras,
        ..._customMantras,
      ]);

  @override
  String getSelectedMantraId() => _selectedId;

  @override
  Future<void> selectMantra(String id) async {
    _selectedId = id;
    await _storage.writeString(selectedMantraKey, id);
  }

  @override
  Future<PickedAudioFile?> pickAudioFile() => _audioFiles.pickAudioFile();

  @override
  Future<Mantra> addCustomMantra({
    required String title,
    required String mantraText,
    String? transliteration,
    String? meaning,
    String? sourceAudioPath,
    String? audioFileName,
  }) async {
    final id = 'custom_${DateTime.now().microsecondsSinceEpoch}';
    final cleanTitle = DevanagariConverter.toHindi(title);
    final cleanText = DevanagariConverter.toHindi(mantraText);
    final cleanTranslit = _nullIfEmpty(transliteration);
    final cleanMeaning = _nullIfEmpty(meaning);

    String? savedPath;
    String? savedName;
    if (sourceAudioPath != null &&
        sourceAudioPath.isNotEmpty &&
        audioFileName != null &&
        audioFileName.isNotEmpty) {
      savedPath = await _audioFiles.saveAudioLocally(
        sourcePath: sourceAudioPath,
        fileName: audioFileName,
        mantraId: id,
      );
      savedName = audioFileName;
    }

    final mantra = Mantra(
      id: id,
      title: cleanTitle,
      devanagari: cleanText,
      playerDevanagari: cleanText,
      transliteration: cleanTranslit,
      meaning: cleanMeaning,
      description: cleanMeaning ?? 'Personal mantra for daily chanting.',
      localAudioPath: savedPath,
      localAudioName: savedName,
      artType: MantraArtType.mandalaConcentric,
      isCustom: true,
    );
    _customMantras.add(mantra);
    await _persistCustomMantras();
    return mantra;
  }

  @override
  Future<Mantra> updateCustomMantra({
    required String id,
    required String title,
    required String mantraText,
    String? transliteration,
    String? meaning,
    String? sourceAudioPath,
    String? audioFileName,
    bool removeAudio = false,
  }) async {
    final index = _customMantras.indexWhere((m) => m.id == id);
    if (index < 0) {
      throw StateError('Custom mantra not found: $id');
    }
    final existing = _customMantras[index];
    final cleanTitle = DevanagariConverter.toHindi(title);
    final cleanText = DevanagariConverter.toHindi(mantraText);
    final cleanTranslit = _nullIfEmpty(transliteration);
    final cleanMeaning = _nullIfEmpty(meaning);

    String? nextAudioPath = existing.localAudioPath;
    String? nextAudioName = existing.localAudioName;
    bool clearAudio = false;

    if (sourceAudioPath != null &&
        sourceAudioPath.isNotEmpty &&
        audioFileName != null &&
        audioFileName.isNotEmpty) {
      final copied = await _audioFiles.saveAudioLocally(
        sourcePath: sourceAudioPath,
        fileName: audioFileName,
        mantraId: id,
      );
      if (existing.localAudioPath != null &&
          existing.localAudioPath != copied) {
        await _audioFiles.deleteLocalFile(existing.localAudioPath);
      }
      nextAudioPath = copied;
      nextAudioName = audioFileName;
    } else if (removeAudio) {
      await _audioFiles.deleteLocalFile(existing.localAudioPath);
      nextAudioPath = null;
      nextAudioName = null;
      clearAudio = true;
    }

    final updated = existing.copyWith(
      title: cleanTitle,
      devanagari: cleanText,
      playerDevanagari: cleanText,
      transliteration: cleanTranslit,
      clearTransliteration: cleanTranslit == null,
      meaning: cleanMeaning,
      clearMeaning: cleanMeaning == null,
      localAudioPath: nextAudioPath,
      localAudioName: nextAudioName,
      clearLocalAudio: clearAudio,
      description: cleanMeaning ?? 'Personal mantra for daily chanting.',
    );
    _customMantras[index] = updated;
    await _persistCustomMantras();
    return updated;
  }

  @override
  Future<String> deleteCustomMantra(String id) async {
    final idx = _customMantras.indexWhere((m) => m.id == id);
    if (idx >= 0) {
      final removed = _customMantras.removeAt(idx);
      await _audioFiles.deleteLocalFile(removed.localAudioPath);
      await _persistCustomMantras();
    }

    if (_selectedId == id) {
      _selectedId = MantraData.defaultMantraId;
      await _storage.writeString(selectedMantraKey, _selectedId);
    }
    return _selectedId;
  }

  Future<void> _persistCustomMantras() async {
    final payload = jsonEncode(_customMantras.map((m) => m.toJson()).toList());
    await _storage.writeString(customMantrasKey, payload);
  }

  String? _nullIfEmpty(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}

/// Alias kept for clarity in tests that pass a fake storage.
class SampleMantraRepository extends LocalMantraRepository {
  SampleMantraRepository({
    StorageService? storageService,
    super.audioFileService,
  }) : super(
          storageService: storageService ?? _InMemoryStorageService(),
        );
}

class _InMemoryStorageService implements StorageService {
  final Map<String, String> _data = {};

  @override
  Future<void> delete(String key) async => _data.remove(key);

  @override
  Future<String?> readString(String key) async => _data[key];

  @override
  Future<void> writeString(String key, String value) async => _data[key] = value;
}
