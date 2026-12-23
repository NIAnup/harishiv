import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:harishiva/app/core/utils/devanagari_converter.dart';
import 'package:harishiva/app/models/mantra.dart';
import 'package:harishiva/app/models/playback_state.dart';
import 'package:harishiva/app/repositories/jap_repository.dart';
import 'package:harishiva/app/repositories/mantra_playback_repository.dart';
import 'package:harishiva/app/repositories/mantra_repository.dart';
import 'package:harishiva/app/services/local_audio_file_service.dart';
import 'package:harishiva/app/services/storage_service.dart';
import 'package:harishiva/main.dart';

class _FakeStorage implements StorageService {
  final Map<String, String> values = {};

  @override
  Future<void> delete(String key) async => values.remove(key);

  @override
  Future<String?> readString(String key) async => values[key];

  @override
  Future<void> writeString(String key, String value) async =>
      values[key] = value;
}

class _FakePlaybackRepository implements MantraPlaybackRepository {
  final StreamController<PlaybackSnapshot> _controller =
      StreamController<PlaybackSnapshot>.broadcast();
  PlaybackSnapshot _snapshot = const PlaybackSnapshot();

  int playCalls = 0;
  int pauseCalls = 0;
  int resumeCalls = 0;
  int stopCalls = 0;
  bool lastForceSpeech = false;
  bool simulateMissingAudio = false;
  bool simulateMissingHindiVoice = false;

  @override
  Stream<PlaybackSnapshot> get snapshotStream => _controller.stream;

  @override
  PlaybackSnapshot get currentSnapshot => _snapshot;

  void _emit(PlaybackSnapshot next) {
    _snapshot = next;
    _controller.add(next);
  }

  @override
  Future<void> prepareMantra(Mantra mantra, {bool preferSpeech = false}) async {
    _emit(
      _snapshot.copyWith(
        activeMantra: mantra,
        mode: preferSpeech
            ? PlaybackSourceMode.speech
            : PlaybackSourceMode.assetAudio,
        status: PlaybackStatus.idle,
        clearError: true,
        clearNotice: true,
      ),
    );
  }

  @override
  Future<void> playMantra(
    Mantra mantra, {
    double? speed,
    int? repeatTarget,
    bool forceSpeech = false,
  }) async {
    playCalls++;
    lastForceSpeech = forceSpeech;
    final targetSpeed = speed ?? _snapshot.speed;
    final targetRepeat = repeatTarget ?? _snapshot.repeatTarget;

    if (!forceSpeech && !mantra.isCustom && simulateMissingAudio) {
      // Automatically falls back to speech without showing missing-file error.
      _emit(
        PlaybackSnapshot(
          activeMantra: mantra,
          mode: PlaybackSourceMode.speech,
          status: PlaybackStatus.playing,
          speed: targetSpeed,
          repeatTarget: targetRepeat,
          currentRepeat: 3.clamp(1, targetRepeat),
          voiceLabel: 'Hindi voice',
        ),
      );
      return;
    }

    if ((forceSpeech || mantra.isCustom) &&
        mantra.containsDevanagari &&
        simulateMissingHindiVoice) {
      _emit(
        PlaybackSnapshot(
          activeMantra: mantra,
          mode: PlaybackSourceMode.speech,
          status: PlaybackStatus.error,
          speed: targetSpeed,
          repeatTarget: targetRepeat,
          currentRepeat: 1,
          error: const PlaybackError(
            kind: PlaybackErrorKind.missingHindiVoice,
            title: 'Hindi voice not installed',
            message: 'Install a Hindi (hi-IN) voice in device settings.',
          ),
        ),
      );
      return;
    }

    if (forceSpeech || (mantra.isCustom && !mantra.hasLocalAudio)) {
      _emit(
        PlaybackSnapshot(
          activeMantra: mantra,
          mode: PlaybackSourceMode.speech,
          status: PlaybackStatus.playing,
          speed: targetSpeed,
          repeatTarget: targetRepeat,
          currentRepeat: 3.clamp(1, targetRepeat),
          voiceLabel: 'Hindi voice',
        ),
      );
      return;
    }

    _emit(
      PlaybackSnapshot(
        activeMantra: mantra,
        mode: mantra.hasLocalAudio
            ? PlaybackSourceMode.localAudio
            : PlaybackSourceMode.assetAudio,
        status: PlaybackStatus.playing,
        speed: targetSpeed,
        repeatTarget: targetRepeat,
        currentRepeat: 1,
        position: const Duration(seconds: 10),
        duration: const Duration(seconds: 42),
      ),
    );
  }

  @override
  Future<void> pause() async {
    pauseCalls++;
    _emit(_snapshot.copyWith(status: PlaybackStatus.paused));
  }

  @override
  Future<void> resume() async {
    resumeCalls++;
    _emit(_snapshot.copyWith(status: PlaybackStatus.playing));
  }

  @override
  Future<void> stop() async {
    stopCalls++;
    _emit(
      _snapshot.copyWith(
        status: PlaybackStatus.idle,
        position: Duration.zero,
        currentRepeat: 1,
        clearNotice: true,
        clearError: true,
      ),
    );
  }

  @override
  Future<void> seek(Duration position) async {
    _emit(_snapshot.copyWith(position: position));
  }

  @override
  Future<void> setSpeed(double speed) async {
    _emit(_snapshot.copyWith(speed: speed));
  }

  @override
  Future<void> setRepeatTarget(int repeatTarget) async {
    _emit(
      _snapshot.copyWith(
        repeatTarget: repeatTarget,
        currentRepeat: _snapshot.currentRepeat.clamp(1, repeatTarget),
      ),
    );
  }

  @override
  Future<void> clearNotice() async {
    _emit(_snapshot.copyWith(clearNotice: true));
  }

  @override
  Future<void> handleAppBackgrounded() async {
    if (_snapshot.isPlaying) {
      await pause();
      _emit(
        _snapshot.copyWith(
          interruptionNotice: 'Paused while the app was in the background.',
        ),
      );
    }
  }

  void dispose() => _controller.close();
}

class _FakeAudioFiles implements LocalAudioFileService {
  final Set<String> savedPaths = {};
  final List<String> deletedPaths = [];
  int _seq = 0;

  @override
  Future<PickedAudioFile?> pickAudioFile() async => const PickedAudioFile(
        path: '/tmp/picked_mantra.mp3',
        name: 'picked_mantra.mp3',
      );

  @override
  Future<String> saveAudioLocally({
    required String sourcePath,
    required String fileName,
    required String mantraId,
  }) async {
    _seq++;
    final dest = '/app_docs/custom_mantra_audio/${mantraId}_$_seq.mp3';
    savedPaths.add(dest);
    return dest;
  }

  @override
  Future<void> deleteLocalFile(String? path) async {
    if (path != null) {
      savedPaths.remove(path);
      deletedPaths.add(path);
    }
  }

  @override
  Future<bool> fileExists(String path) async => savedPaths.contains(path);
}

void main() {
  test('DevanagariConverter converts English/Hinglish titles to Hindi offline',
      () {
    expect(DevanagariConverter.toHindi('Om Namah Shivaya'), 'ॐ नमः शिवाय');
    expect(DevanagariConverter.toHindi('Vasudeva Mantra'), 'वासुदेव मंत्र');
    expect(DevanagariConverter.toHindi('Morning Gayatri'), 'प्रातः गायत्री');
    expect(DevanagariConverter.toHindi('ॐ शान्तिः'), 'ॐ शान्तिः');
    expect(DevanagariConverter.toHindi('Shri Ram 108'), 'श्री राम 108');

    // Phonetic fallback leaves zero Latin characters
    final unknown = DevanagariConverter.toHindi('kamal bharat');
    expect(DevanagariConverter.hasLatin(unknown), isFalse);
    expect(DevanagariConverter.hasDevanagari(unknown), isTrue);
  });

  test('LocalMantraRepository persists custom CRUD and selection offline',
      () async {
    final storage = _FakeStorage();
    final repo = LocalMantraRepository(storageService: storage);
    await repo.load();

    // Add custom mantra (both Latin title and mantra text converted to Hindi)
    final added = await repo.addCustomMantra(
      title: 'Vasudeva Mantra',
      mantraText: 'Om Namah Shivaya\nShri Ram Jai Ram',
      transliteration: 'Om Namo Bhagavate Vasudevaya',
      meaning: 'I bow to Lord Vasudeva.',
    );
    expect(added.isCustom, isTrue);
    expect(added.title, 'वासुदेव मंत्र');
    expect(added.devanagari, 'ॐ नमः शिवाय\nश्री राम जय राम');
    expect(DevanagariConverter.hasLatin(added.title), isFalse);
    expect(DevanagariConverter.hasLatin(added.devanagari), isFalse);
    expect(added.containsDevanagari, isTrue);
    await repo.selectMantra(added.id);

    // Reload from same storage (simulates app restart)
    final reloaded = LocalMantraRepository(storageService: storage);
    await reloaded.load();
    expect(reloaded.getSelectedMantraId(), added.id);
    expect(reloaded.getMantras().any((m) => m.id == added.id), isTrue);

    // Edit custom mantra
    final updated = await reloaded.updateCustomMantra(
      id: added.id,
      title: 'वासुदेव नया मंत्र',
      mantraText: 'ॐ नमो भगवते वासुदेवाय नमः',
    );
    expect(updated.title, 'वासुदेव नया मंत्र');
    expect(updated.transliteration, isNull);

    // Deleting selected custom mantra falls back cleanly to default built-in
    final fallbackId = await reloaded.deleteCustomMantra(added.id);
    expect(fallbackId, 'shiva');
    expect(reloaded.getMantras().any((m) => m.id == added.id), isFalse);
  });

  test('Deleting a custom mantra does not delete past chanting logs', () async {
    final storage = _FakeStorage();
    final mantraRepo = LocalMantraRepository(storageService: storage);
    await mantraRepo.load();
    final japRepo = SampleJapRepository();

    final custom = await mantraRepo.addCustomMantra(
      title: 'My Sankalpa',
      mantraText: 'ॐ शान्तिः',
    );
    japRepo.addOfflineEntry(
      mantraTitle: custom.title,
      mantraDevanagari: custom.devanagari,
      malas: 1,
    );
    final countBefore = japRepo.getProgressSummary().entries.length;

    await mantraRepo.deleteCustomMantra(custom.id);
    expect(japRepo.getProgressSummary().entries.length, countBefore);
    expect(
      japRepo
          .getProgressSummary()
          .entries
          .any((e) => e.mantraTitle == custom.title),
      isTrue,
    );
  });

  test('Custom mantra local audio copies, replaces, removes, and deletes safely',
      () async {
    final storage = _FakeStorage();
    final audioFiles = _FakeAudioFiles();
    final repo = LocalMantraRepository(
      storageService: storage,
      audioFileService: audioFiles,
    );
    await repo.load();

    // Add with uploaded audio
    final added = await repo.addCustomMantra(
      title: 'Shiva Dhun',
      mantraText: 'ॐ नमः शिवाय',
      sourceAudioPath: '/tmp/shiva.mp3',
      audioFileName: 'shiva.mp3',
    );
    expect(added.hasLocalAudio, isTrue);
    expect(added.localAudioName, 'shiva.mp3');
    final firstPath = added.localAudioPath!;
    expect(audioFiles.savedPaths.contains(firstPath), isTrue);

    // Replace uploaded audio -> old local copy is deleted
    final replaced = await repo.updateCustomMantra(
      id: added.id,
      title: 'Shiva Dhun',
      mantraText: 'ॐ नमः शिवाय',
      sourceAudioPath: '/tmp/shiva_new.mp3',
      audioFileName: 'shiva_new.mp3',
    );
    expect(replaced.localAudioName, 'shiva_new.mp3');
    final secondPath = replaced.localAudioPath!;
    expect(audioFiles.deletedPaths.contains(firstPath), isTrue);
    expect(audioFiles.savedPaths.contains(secondPath), isTrue);

    // Persists across reload
    final reloaded = LocalMantraRepository(
      storageService: storage,
      audioFileService: audioFiles,
    );
    await reloaded.load();
    final loaded = reloaded.getMantras().firstWhere((m) => m.id == added.id);
    expect(loaded.localAudioPath, secondPath);
    expect(loaded.localAudioName, 'shiva_new.mp3');

    // Delete mantra -> local file deleted too
    await reloaded.deleteCustomMantra(added.id);
    expect(audioFiles.deletedPaths.contains(secondPath), isTrue);
    expect(audioFiles.savedPaths.isEmpty, isTrue);
  });

  testWidgets(
      'Player plays uploaded local audio with seek bar when present',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 884));
    final storage = _FakeStorage();
    final audioFiles = _FakeAudioFiles();
    final mantraRepo = LocalMantraRepository(
      storageService: storage,
      audioFileService: audioFiles,
    );
    await mantraRepo.load();
    final custom = await mantraRepo.addCustomMantra(
      title: 'Morning Om',
      mantraText: 'ॐ',
      sourceAudioPath: '/tmp/morning_om.mp3',
      audioFileName: 'morning_om.mp3',
    );
    final playbackRepo = _FakePlaybackRepository();
    addTearDown(playbackRepo.dispose);

    await tester.pumpWidget(
      NaamJapApp(
        mantraRepository: mantraRepo,
        playbackRepository: playbackRepo,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mantras'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.bySemanticsLabel('Play ${custom.title}'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('morning_om.mp3'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Play ${custom.title}'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    // Played as real audio (NOT forced to speech) with real seek Slider
    expect(playbackRepo.lastForceSpeech, isFalse);
    expect(find.byType(Slider), findsOneWidget);
  });

  testWidgets(
      'Player auto-falls back to speech (no error banner or seek bar) and toggles Play/Pause without Stop button',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 884));
    final storage = _FakeStorage();
    final mantraRepo = LocalMantraRepository(storageService: storage);
    await mantraRepo.load();
    final playbackRepo = _FakePlaybackRepository()..simulateMissingAudio = true;
    addTearDown(playbackRepo.dispose);

    await tester.pumpWidget(
      NaamJapApp(
        mantraRepository: mantraRepo,
        playbackRepository: playbackRepo,
      ),
    );
    await tester.pumpAndSettle();

    // Open Mantras tab and tap Play on Om
    await tester.tap(find.text('Mantras'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Play Om'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    // Seamlessly plays via speech with NO missing-audio error and NO seek bar
    expect(find.text('Audio file not added yet'), findsNothing);
    expect(find.text('Reading aloud · Hindi voice'), findsOneWidget);
    expect(find.text('3 of 108'), findsOneWidget);
    expect(find.byType(Slider), findsNothing);
    expect(find.bySemanticsLabel('Stop mantra'), findsNothing);

    // Repeat 1 & 21 update progress label cleanly
    await tester.ensureVisible(find.text('21'));
    await tester.tap(find.text('21'));
    await tester.pump();
    expect(find.text('3 of 21'), findsOneWidget);

    await tester.ensureVisible(find.text('1'));
    await tester.tap(find.text('1'));
    await tester.pump();
    expect(find.text('1 of 1'), findsOneWidget);

    // Center button toggles Pause -> Play/Resume
    await tester.ensureVisible(find.bySemanticsLabel('Pause mantra'));
    await tester.tap(find.bySemanticsLabel('Pause mantra'));
    await tester.pump();
    expect(playbackRepo.pauseCalls, 1);

    await tester.tap(find.bySemanticsLabel('Resume mantra'));
    await tester.pump();
    expect(playbackRepo.resumeCalls, 1);
  });
}
