import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

/// Represents an audio file picked by the user before it is copied locally.
class PickedAudioFile {
  const PickedAudioFile({
    required this.path,
    required this.name,
  });

  final String path;
  final String name;
}

/// Service interface for picking and storing custom mantra audio files on-device.
/// All files stay strictly local (no backend uploads).
abstract class LocalAudioFileService {
  Future<PickedAudioFile?> pickAudioFile();
  Future<String> saveAudioLocally({
    required String sourcePath,
    required String fileName,
    required String mantraId,
  });
  Future<void> deleteLocalFile(String? path);
  Future<bool> fileExists(String path);
}

/// Production implementation using `file_picker` and `path_provider`.
class DeviceLocalAudioFileService implements LocalAudioFileService {
  static const List<String> allowedExtensions = [
    'mp3',
    'm4a',
    'wav',
    'aac',
    'ogg',
    'flac',
  ];

  static const String _audioFolderName = 'custom_mantra_audio';

  @override
  Future<PickedAudioFile?> pickAudioFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
      allowMultiple: false,
      withData: false,
    );
    if (result == null || result.files.isEmpty) return null;

    final file = result.files.single;
    final path = file.path;
    if (path == null || path.isEmpty) return null;

    return PickedAudioFile(
      path: path,
      name: file.name,
    );
  }

  @override
  Future<String> saveAudioLocally({
    required String sourcePath,
    required String fileName,
    required String mantraId,
  }) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw const FileSystemException('Selected audio file could not be read.');
    }

    final appDir = await getApplicationDocumentsDirectory();
    final audioDir = Directory('${appDir.path}/$_audioFolderName');
    if (!await audioDir.exists()) {
      await audioDir.create(recursive: true);
    }

    final dotIndex = fileName.lastIndexOf('.');
    final ext = dotIndex >= 0 ? fileName.substring(dotIndex) : '.mp3';
    final safeId = mantraId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final stamp = DateTime.now().microsecondsSinceEpoch;
    final destPath = '${audioDir.path}/${safeId}_$stamp$ext';

    final copied = await source.copy(destPath);
    return copied.path;
  }

  @override
  Future<void> deleteLocalFile(String? path) async {
    if (path == null || path.isEmpty) return;
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Deletion failures should not block mantra updates/deletes.
    }
  }

  @override
  Future<bool> fileExists(String path) async {
    if (path.isEmpty) return false;
    try {
      return await File(path).exists();
    } catch (_) {
      return false;
    }
  }
}
