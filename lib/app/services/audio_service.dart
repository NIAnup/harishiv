import 'dart:async';

import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import '../core/constants/app_strings.dart';
import '../models/mantra.dart';
import '../models/playback_state.dart';

/// Service interface for mantra playback (asset audio + offline TTS) and bell sound.
abstract class AudioService {
  Stream<PlaybackSnapshot> get snapshotStream;
  PlaybackSnapshot get currentSnapshot;

  Future<void> prepareMantra(Mantra mantra, {bool preferSpeech = false});
  Future<void> playMantra(
    Mantra mantra, {
    double? speed,
    int? repeatTarget,
    bool forceSpeech = false,
  });
  Future<void> pause();
  Future<void> resume();
  Future<void> stop();
  Future<void> seek(Duration position);
  Future<void> setSpeed(double speed);
  Future<void> setRepeatTarget(int repeatTarget);
  Future<void> clearNotice();
  Future<void> playBell();
  Future<void> handleAppBackgrounded();
  Future<void> dispose();
}

/// Production implementation combining `just_audio`, `flutter_tts`, and
/// `audio_session` for single-stream playback, interruption safety, and clear errors.
class DeviceAudioService implements AudioService {
  DeviceAudioService({
    AudioPlayer? audioPlayer,
    FlutterTts? tts,
    Future<AudioSession> Function()? sessionProvider,
    Future<bool> Function(String assetPath)? assetExistsCheck,
    Future<bool> Function(String filePath)? fileExistsCheck,
  })  : _audioPlayer = audioPlayer ?? AudioPlayer(),
        _tts = tts ?? FlutterTts(),
        _sessionProvider = sessionProvider ?? _defaultSessionProvider,
        _assetExistsCheck = assetExistsCheck ?? _defaultAssetExists,
        _fileExistsCheck = fileExistsCheck ?? _defaultFileExists;

  static Future<AudioSession> _defaultSessionProvider() =>
      AudioSession.instance;

  final AudioPlayer _audioPlayer;
  final FlutterTts _tts;
  final Future<AudioSession> Function() _sessionProvider;
  final Future<bool> Function(String assetPath) _assetExistsCheck;
  final Future<bool> Function(String filePath) _fileExistsCheck;

  final StreamController<PlaybackSnapshot> _controller =
      StreamController<PlaybackSnapshot>.broadcast();

  PlaybackSnapshot _snapshot = const PlaybackSnapshot();
  AudioSession? _audioSession;
  StreamSubscription<AudioInterruptionEvent>? _interruptionSub;
  StreamSubscription<void>? _noisySub;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;
  StreamSubscription<PlayerState>? _playerStateSub;

  bool _initialized = false;
  int _playbackToken = 0;
  bool _ttsSpeaking = false;
  Completer<void>? _ttsCompleter;

  static Future<bool> _defaultAssetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _defaultFileExists(String path) async {
    try {
      return await File(path).exists();
    } catch (_) {
      return false;
    }
  }

  @override
  Stream<PlaybackSnapshot> get snapshotStream => _controller.stream;

  @override
  PlaybackSnapshot get currentSnapshot => _snapshot;

  void _emit(PlaybackSnapshot next) {
    _snapshot = next;
    if (!_controller.isClosed) {
      _controller.add(next);
    }
  }

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _initialized = true;

    try {
      final session = await _sessionProvider();
      _audioSession = session;
      await session.configure(const AudioSessionConfiguration.speech());

      _interruptionSub = session.interruptionEventStream.listen((event) {
        if (event.begin && _snapshot.isPlaying) {
          unawaited(
            pause().then((_) {
              _emit(
                _snapshot.copyWith(
                  interruptionNotice: AppStrings.pausedForInterruption,
                ),
              );
            }),
          );
        }
      });

      _noisySub = session.becomingNoisyEventStream.listen((_) {
        if (_snapshot.isPlaying) {
          unawaited(
            pause().then((_) {
              _emit(
                _snapshot.copyWith(
                  interruptionNotice: AppStrings.pausedHeadphonesUnplugged,
                ),
              );
            }),
          );
        }
      });
    } catch (e) {
      debugPrint('AudioSession setup warning: $e');
    }

    _positionSub = _audioPlayer.positionStream.listen((pos) {
      if (_snapshot.isAudioFile && _snapshot.activeMantra != null) {
        _emit(_snapshot.copyWith(position: pos));
      }
    });

    _durationSub = _audioPlayer.durationStream.listen((dur) {
      if (_snapshot.isAudioFile && dur != null) {
        _emit(_snapshot.copyWith(duration: dur));
      }
    });

    _playerStateSub = _audioPlayer.playerStateStream.listen((state) {
      if (!_snapshot.isAudioFile) return;
      if (state.processingState == ProcessingState.completed) {
        unawaited(_handleAssetTrackCompleted());
      }
    });

    try {
      await _tts.awaitSpeakCompletion(true);
      _tts.setCompletionHandler(_completeTtsUtterance);
      _tts.setCancelHandler(_completeTtsUtterance);
      _tts.setErrorHandler((msg) {
        _completeTtsUtterance();
      });
    } catch (e) {
      debugPrint('FlutterTts init warning: $e');
    }
  }

  void _completeTtsUtterance() {
    _ttsSpeaking = false;
    final completer = _ttsCompleter;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  Future<void> _stopEnginesOnly() async {
    _playbackToken++;
    _completeTtsUtterance();
    try {
      await _audioPlayer.stop();
    } catch (_) {}
    try {
      await _tts.stop();
    } catch (_) {}
  }

  @override
  Future<void> prepareMantra(Mantra mantra, {bool preferSpeech = false}) async {
    await _ensureInitialized();
    await _stopEnginesOnly();

    final isSame = _snapshot.activeMantra?.id == mantra.id;
    final speed = _snapshot.speed;
    final repeatTarget = _snapshot.repeatTarget;

    if (!preferSpeech && mantra.hasLocalAudio) {
      final exists = await _fileExistsCheck(mantra.localAudioPath!);
      if (exists) {
        _emit(
          PlaybackSnapshot(
            activeMantra: mantra,
            mode: PlaybackSourceMode.localAudio,
            status: PlaybackStatus.idle,
            speed: speed,
            repeatTarget: repeatTarget,
            currentRepeat: 1,
          ),
        );
        return;
      }
    }

    if (!preferSpeech &&
        !mantra.isCustom &&
        mantra.audioAssetPath != null &&
        mantra.audioAssetPath!.isNotEmpty) {
      final exists = await _assetExistsCheck(mantra.audioAssetPath!);
      if (exists) {
        _emit(
          PlaybackSnapshot(
            activeMantra: mantra,
            mode: PlaybackSourceMode.assetAudio,
            status: PlaybackStatus.idle,
            speed: speed,
            repeatTarget: repeatTarget,
            currentRepeat: 1,
          ),
        );
        return;
      }
    }

    // No bundled audio file (or custom mantra): prepare directly for TTS.
    _emit(
      PlaybackSnapshot(
        activeMantra: mantra,
        mode: PlaybackSourceMode.speech,
        status: isSame ? _snapshot.status : PlaybackStatus.idle,
        speed: speed,
        repeatTarget: repeatTarget,
        currentRepeat: 1,
        voiceLabel: mantra.containsDevanagari
            ? AppStrings.voiceHindiLabel
            : AppStrings.voiceEnglishLabel,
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
    await _ensureInitialized();
    await _stopEnginesOnly();

    final token = _playbackToken;
    final targetSpeed = speed ?? _snapshot.speed;
    final targetRepeat = repeatTarget ?? _snapshot.repeatTarget;

    _emit(
      PlaybackSnapshot(
        activeMantra: mantra,
        mode: forceSpeech
            ? PlaybackSourceMode.speech
            : (mantra.hasLocalAudio
                ? PlaybackSourceMode.localAudio
                : (mantra.isCustom
                    ? PlaybackSourceMode.speech
                    : PlaybackSourceMode.assetAudio)),
        status: PlaybackStatus.loading,
        speed: targetSpeed,
        repeatTarget: targetRepeat,
        currentRepeat: 1,
      ),
    );

    // Activate audio focus session before starting sound.
    try {
      await _audioSession?.setActive(true);
    } catch (_) {}

    if (token != _playbackToken) return;

    // 1. Custom uploaded local audio file (highest priority for user mantras).
    if (!forceSpeech && mantra.hasLocalAudio) {
      final localPath = mantra.localAudioPath!;
      final exists = await _fileExistsCheck(localPath);
      if (token != _playbackToken) return;

      if (exists) {
        try {
          final duration = await _audioPlayer.setFilePath(localPath);
          await _audioPlayer.setSpeed(targetSpeed);
          if (token != _playbackToken) return;

          _emit(
            _snapshot.copyWith(
              mode: PlaybackSourceMode.localAudio,
              status: PlaybackStatus.playing,
              duration: duration ?? Duration.zero,
              position: Duration.zero,
              currentRepeat: 1,
              clearError: true,
              clearNotice: true,
            ),
          );
          unawaited(_audioPlayer.play());
          return;
        } catch (e) {
          debugPrint('Local audio playback failed, falling back to TTS: $e');
        }
      }
    }

    // 2. Built-in bundled audio asset (if present).
    final shouldTryAsset = !forceSpeech &&
        !mantra.isCustom &&
        mantra.audioAssetPath != null &&
        mantra.audioAssetPath!.isNotEmpty;

    if (shouldTryAsset) {
      final path = mantra.audioAssetPath!;
      final exists = await _assetExistsCheck(path);
      if (token != _playbackToken) return;

      if (exists) {
        try {
          final duration = await _audioPlayer.setAsset(path);
          await _audioPlayer.setSpeed(targetSpeed);
          if (token != _playbackToken) return;

          _emit(
            _snapshot.copyWith(
              mode: PlaybackSourceMode.assetAudio,
              status: PlaybackStatus.playing,
              duration: duration ?? Duration.zero,
              position: Duration.zero,
              currentRepeat: 1,
              clearError: true,
              clearNotice: true,
            ),
          );
          unawaited(_audioPlayer.play());
          return;
        } catch (e) {
          debugPrint('Asset playback failed, falling back to TTS: $e');
        }
      }
    }

    // No bundled audio asset (or asset failed): automatically read aloud via TTS.
    await _startSpeechLoop(
      mantra: mantra,
      startRepeat: 1,
      repeatTarget: targetRepeat,
      speed: targetSpeed,
      token: token,
    );
  }

  Future<void> _handleAssetTrackCompleted() async {
    final token = _playbackToken;
    if (_snapshot.currentRepeat < _snapshot.repeatTarget) {
      final nextRep = _snapshot.currentRepeat + 1;
      _emit(
        _snapshot.copyWith(
          currentRepeat: nextRep,
          position: Duration.zero,
          status: PlaybackStatus.playing,
        ),
      );
      try {
        await _audioPlayer.seek(Duration.zero);
        if (token == _playbackToken) {
          unawaited(_audioPlayer.play());
        }
      } catch (_) {}
    } else {
      await _audioSession?.setActive(false);
      _emit(
        _snapshot.copyWith(
          status: PlaybackStatus.completed,
          position: _snapshot.duration,
        ),
      );
    }
  }

  Future<void> _startSpeechLoop({
    required Mantra mantra,
    required int startRepeat,
    required int repeatTarget,
    required double speed,
    required int token,
  }) async {
    final needsHindi = mantra.containsDevanagari;
    final voiceResult = await _configureTtsVoice(needsHindi: needsHindi);
    if (token != _playbackToken) return;

    if (voiceResult.error != null) {
      _emit(
        _snapshot.copyWith(
          mode: PlaybackSourceMode.speech,
          status: PlaybackStatus.error,
          error: voiceResult.error,
          clearVoiceLabel: true,
        ),
      );
      return;
    }

    try {
      await _tts.setSpeechRate(_mapSpeedToTtsRate(speed));
      await _tts.setPitch(0.96);
    } catch (_) {}

    _emit(
      _snapshot.copyWith(
        mode: PlaybackSourceMode.speech,
        status: PlaybackStatus.playing,
        voiceLabel: voiceResult.label,
        position: Duration.zero,
        duration: Duration.zero,
        clearError: true,
        clearNotice: true,
      ),
    );

    final text = mantra.speakableText;
    for (int rep = startRepeat; rep <= repeatTarget; rep++) {
      if (token != _playbackToken) return;

      _emit(
        _snapshot.copyWith(
          currentRepeat: rep,
          status: PlaybackStatus.playing,
        ),
      );

      final completer = Completer<void>();
      _ttsCompleter = completer;
      _ttsSpeaking = true;

      try {
        final result = await _tts.speak(text);
        if (result == 0 && !completer.isCompleted) {
          _ttsSpeaking = false;
          completer.complete();
        }
      } catch (_) {
        if (!completer.isCompleted) {
          _ttsSpeaking = false;
          completer.complete();
        }
        if (token == _playbackToken) {
          _emit(
            _snapshot.copyWith(
              status: PlaybackStatus.error,
              error: const PlaybackError(
                kind: PlaybackErrorKind.playbackFailed,
                title: AppStrings.errorSpeechFailedTitle,
                message: AppStrings.errorSpeechFailedMessage,
              ),
            ),
          );
        }
        return;
      }

      if (_ttsSpeaking) {
        await completer.future;
      }
      if (token != _playbackToken) return;

      if (rep < repeatTarget) {
        await Future<void>.delayed(const Duration(milliseconds: 450));
      }
    }

    if (token == _playbackToken) {
      try {
        await _audioSession?.setActive(false);
      } catch (_) {}
      _emit(
        _snapshot.copyWith(
          status: PlaybackStatus.completed,
          currentRepeat: repeatTarget,
        ),
      );
    }
  }

  Future<_VoiceConfigResult> _configureTtsVoice({
    required bool needsHindi,
  }) async {
    try {
      final rawVoices = await _tts.getVoices;
      final voices = <Map<String, String>>[];
      if (rawVoices is List) {
        for (final entry in rawVoices) {
          if (entry is Map) {
            final name = entry['name']?.toString() ?? '';
            final locale = entry['locale']?.toString() ?? '';
            if (name.isNotEmpty && locale.isNotEmpty) {
              voices.add({'name': name, 'locale': locale});
            }
          }
        }
      }

      if (needsHindi) {
        final hindiExact = voices.where(
          (v) => v['locale']!.toLowerCase().replaceAll('_', '-') == 'hi-in',
        );
        final hindiAny = voices.where(
          (v) => v['locale']!.toLowerCase().startsWith('hi'),
        );
        final picked = hindiExact.isNotEmpty
            ? hindiExact.first
            : (hindiAny.isNotEmpty ? hindiAny.first : null);

        if (picked != null) {
          await _tts.setLanguage(picked['locale']!);
          await _tts.setVoice(picked);
          return const _VoiceConfigResult(label: AppStrings.voiceHindiLabel);
        }

        // Check language availability directly as a second signal.
        final isHiAvailable = await _tts.isLanguageAvailable('hi-IN');
        if (isHiAvailable == true || isHiAvailable == 1) {
          await _tts.setLanguage('hi-IN');
          return const _VoiceConfigResult(label: AppStrings.voiceHindiLabel);
        }

        return const _VoiceConfigResult(
          error: PlaybackError(
            kind: PlaybackErrorKind.missingHindiVoice,
            title: AppStrings.errorMissingHindiVoiceTitle,
            message: AppStrings.errorMissingHindiVoiceMessage,
          ),
        );
      }

      // Non-Devanagari text: prefer en-IN, then en-US, then any English voice.
      final enIn = voices.where(
        (v) => v['locale']!.toLowerCase().replaceAll('_', '-') == 'en-in',
      );
      final enUs = voices.where(
        (v) => v['locale']!.toLowerCase().replaceAll('_', '-') == 'en-us',
      );
      final enAny = voices.where(
        (v) => v['locale']!.toLowerCase().startsWith('en'),
      );
      final picked = enIn.isNotEmpty
          ? enIn.first
          : (enUs.isNotEmpty
              ? enUs.first
              : (enAny.isNotEmpty ? enAny.first : null));

      if (picked != null) {
        await _tts.setLanguage(picked['locale']!);
        await _tts.setVoice(picked);
        return const _VoiceConfigResult(label: AppStrings.voiceEnglishLabel);
      }

      final isEnAvailable = await _tts.isLanguageAvailable('en-US');
      if (isEnAvailable == true || isEnAvailable == 1) {
        await _tts.setLanguage('en-US');
        return const _VoiceConfigResult(label: AppStrings.voiceEnglishLabel);
      }

      return const _VoiceConfigResult(
        error: PlaybackError(
          kind: PlaybackErrorKind.missingEnglishVoice,
          title: AppStrings.errorMissingEnglishVoiceTitle,
          message: AppStrings.errorMissingEnglishVoiceMessage,
        ),
      );
    } catch (_) {
      return _VoiceConfigResult(
        error: PlaybackError(
          kind: needsHindi
              ? PlaybackErrorKind.missingHindiVoice
              : PlaybackErrorKind.missingEnglishVoice,
          title: needsHindi
              ? AppStrings.errorMissingHindiVoiceTitle
              : AppStrings.errorMissingEnglishVoiceTitle,
          message: needsHindi
              ? AppStrings.errorMissingHindiVoiceMessage
              : AppStrings.errorMissingEnglishVoiceMessage,
        ),
      );
    }
  }

  double _mapSpeedToTtsRate(double speed) {
    if (speed <= 0.75) return 0.36;
    if (speed >= 1.25) return 0.58;
    return 0.48;
  }

  @override
  Future<void> pause() async {
    if (!_snapshot.isPlaying && !_snapshot.isLoading) return;
    _playbackToken++;
    if (_snapshot.isAudioFile) {
      try {
        await _audioPlayer.pause();
      } catch (_) {}
    } else if (_snapshot.mode == PlaybackSourceMode.speech) {
      _completeTtsUtterance();
      try {
        await _tts.stop();
      } catch (_) {}
    }
    _emit(_snapshot.copyWith(status: PlaybackStatus.paused));
  }

  @override
  Future<void> resume() async {
    final mantra = _snapshot.activeMantra;
    if (mantra == null) return;

    await _ensureInitialized();
    try {
      await _audioSession?.setActive(true);
    } catch (_) {}

    if (_snapshot.isAudioFile) {
      _emit(
        _snapshot.copyWith(
          status: PlaybackStatus.playing,
          clearNotice: true,
          clearError: true,
        ),
      );
      unawaited(_audioPlayer.play());
      return;
    }

    if (_snapshot.mode == PlaybackSourceMode.speech) {
      final token = ++_playbackToken;
      await _startSpeechLoop(
        mantra: mantra,
        startRepeat: _snapshot.currentRepeat.clamp(1, _snapshot.repeatTarget),
        repeatTarget: _snapshot.repeatTarget,
        speed: _snapshot.speed,
        token: token,
      );
    }
  }

  @override
  Future<void> stop() async {
    await _stopEnginesOnly();
    try {
      await _audioSession?.setActive(false);
    } catch (_) {}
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
    if (!_snapshot.hasRealDuration) return;
    final clamped = Duration(
      milliseconds: position.inMilliseconds.clamp(
        0,
        _snapshot.duration.inMilliseconds,
      ),
    );
    try {
      await _audioPlayer.seek(clamped);
      _emit(_snapshot.copyWith(position: clamped));
    } catch (_) {}
  }

  @override
  Future<void> setSpeed(double speed) async {
    _emit(_snapshot.copyWith(speed: speed));
    if (_snapshot.isAudioFile) {
      try {
        await _audioPlayer.setSpeed(speed);
      } catch (_) {}
    } else if (_snapshot.mode == PlaybackSourceMode.speech &&
        _snapshot.isPlaying &&
        _snapshot.activeMantra != null) {
      // Restart current repetition cleanly at the new speed.
      final token = ++_playbackToken;
      _completeTtsUtterance();
      try {
        await _tts.stop();
      } catch (_) {}
      await _startSpeechLoop(
        mantra: _snapshot.activeMantra!,
        startRepeat: _snapshot.currentRepeat.clamp(1, _snapshot.repeatTarget),
        repeatTarget: _snapshot.repeatTarget,
        speed: speed,
        token: token,
      );
    }
  }

  @override
  Future<void> setRepeatTarget(int repeatTarget) async {
    final clampedRepeat = _snapshot.currentRepeat.clamp(1, repeatTarget);
    _emit(
      _snapshot.copyWith(
        repeatTarget: repeatTarget,
        currentRepeat: clampedRepeat,
      ),
    );
    if (_snapshot.mode == PlaybackSourceMode.speech &&
        _snapshot.isPlaying &&
        _snapshot.activeMantra != null) {
      final token = ++_playbackToken;
      _completeTtsUtterance();
      try {
        await _tts.stop();
      } catch (_) {}
      await _startSpeechLoop(
        mantra: _snapshot.activeMantra!,
        startRepeat: clampedRepeat,
        repeatTarget: repeatTarget,
        speed: _snapshot.speed,
        token: token,
      );
    }
  }

  @override
  Future<void> clearNotice() async {
    _emit(_snapshot.copyWith(clearNotice: true));
  }

  @override
  Future<void> playBell() async {
    // Bell chime asset can be plugged in under assets/audio/bell.mp3 later.
  }

  @override
  Future<void> handleAppBackgrounded() async {
    if (_snapshot.isPlaying || _snapshot.isLoading) {
      await pause();
      _emit(
        _snapshot.copyWith(
          interruptionNotice: AppStrings.pausedInBackground,
        ),
      );
    }
  }

  @override
  Future<void> dispose() async {
    await _stopEnginesOnly();
    await _interruptionSub?.cancel();
    await _noisySub?.cancel();
    await _positionSub?.cancel();
    await _durationSub?.cancel();
    await _playerStateSub?.cancel();
    await _audioPlayer.dispose();
    await _controller.close();
  }
}

class _VoiceConfigResult {
  const _VoiceConfigResult({this.label, this.error});

  final String? label;
  final PlaybackError? error;
}
