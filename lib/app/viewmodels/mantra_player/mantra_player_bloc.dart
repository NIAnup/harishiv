import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/mantra.dart';
import '../../models/playback_state.dart';
import '../../repositories/mantra_playback_repository.dart';
import '../../repositories/mantra_repository.dart';
import 'mantra_player_event.dart';
import 'mantra_player_state.dart';

class MantraPlayerBloc extends Bloc<MantraPlayerEvent, MantraPlayerState> {
  MantraPlayerBloc({
    required MantraRepository mantraRepository,
    required MantraPlaybackRepository playbackRepository,
    Mantra? initialMantra,
  })  : _playbackRepository = playbackRepository,
        super(
          _createInitial(
            mantraRepository,
            playbackRepository,
            initialMantra,
          ),
        ) {
    on<MantraPlayerStarted>(_onStarted);
    on<MantraPlayerPlayToggled>(_onPlayToggled);
    on<MantraPlayerFallbackSpeechRequested>(_onFallbackSpeech);
    on<MantraPlayerRetryRequested>(_onRetry);
    on<MantraPlayerStopRequested>(_onStop);
    on<MantraPlayerNextRequested>(_onNext);
    on<MantraPlayerPreviousRequested>(_onPrevious);
    on<MantraPlayerSeekRequested>(_onSeek);
    on<MantraPlayerSpeedSelected>(_onSpeedSelected);
    on<MantraPlayerRepeatSelected>(_onRepeatSelected);
    on<MantraPlayerAppBackgrounded>(_onAppBackgrounded);
    on<MantraPlayerSnapshotUpdated>(_onSnapshotUpdated);

    _snapshotSub = _playbackRepository.snapshotStream.listen((snapshot) {
      if (!isClosed) {
        add(MantraPlayerSnapshotUpdated(snapshot));
      }
    });
  }

  final MantraPlaybackRepository _playbackRepository;
  StreamSubscription<PlaybackSnapshot>? _snapshotSub;
  bool _forceSpeechForCurrent = false;

  static const List<double> speedOptions = [0.75, 1.0, 1.25];
  static const List<int> repeatOptions = [1, 11, 21, 108];

  static MantraPlayerState _createInitial(
    MantraRepository repository,
    MantraPlaybackRepository playbackRepository,
    Mantra? initialMantra,
  ) {
    final mantras = repository.getMantras();
    final targetId = initialMantra?.id ?? repository.getSelectedMantraId();
    final index = mantras.indexWhere((m) => m.id == targetId);
    final resolvedIndex = index >= 0 ? index : 0;
    return MantraPlayerState(
      mantras: mantras,
      currentIndex: resolvedIndex,
      snapshot: playbackRepository.currentSnapshot.copyWith(
        activeMantra: mantras[resolvedIndex],
      ),
    );
  }

  Future<void> _onStarted(
    MantraPlayerStarted event,
    Emitter<MantraPlayerState> emit,
  ) async {
    _forceSpeechForCurrent =
        state.currentMantra.isCustom && !state.currentMantra.hasLocalAudio;
    if (event.autoPlay) {
      await _playbackRepository.playMantra(
        state.currentMantra,
        speed: state.speed,
        repeatTarget: state.repeatTarget,
        forceSpeech: _forceSpeechForCurrent,
      );
    } else {
      await _playbackRepository.prepareMantra(
        state.currentMantra,
        preferSpeech: _forceSpeechForCurrent,
      );
    }
  }

  Future<void> _onPlayToggled(
    MantraPlayerPlayToggled event,
    Emitter<MantraPlayerState> emit,
  ) async {
    if (state.isPlaying || state.isLoading) {
      await _playbackRepository.pause();
    } else if (state.isPaused &&
        state.snapshot.activeMantra?.id == state.currentMantra.id) {
      await _playbackRepository.resume();
    } else {
      await _playbackRepository.playMantra(
        state.currentMantra,
        speed: state.speed,
        repeatTarget: state.repeatTarget,
        forceSpeech: _forceSpeechForCurrent,
      );
    }
  }

  Future<void> _onFallbackSpeech(
    MantraPlayerFallbackSpeechRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    _forceSpeechForCurrent = true;
    await _playbackRepository.playMantra(
      state.currentMantra,
      speed: state.speed,
      repeatTarget: state.repeatTarget,
      forceSpeech: true,
    );
  }

  Future<void> _onRetry(
    MantraPlayerRetryRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.playMantra(
      state.currentMantra,
      speed: state.speed,
      repeatTarget: state.repeatTarget,
      forceSpeech: _forceSpeechForCurrent,
    );
  }

  Future<void> _onStop(
    MantraPlayerStopRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.stop();
  }

  Future<void> _onNext(
    MantraPlayerNextRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    final nextIndex = (state.currentIndex + 1) % state.mantras.length;
    await _switchToIndex(nextIndex, emit);
  }

  Future<void> _onPrevious(
    MantraPlayerPreviousRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    final prevIndex =
        (state.currentIndex - 1 + state.mantras.length) % state.mantras.length;
    await _switchToIndex(prevIndex, emit);
  }

  Future<void> _switchToIndex(
    int index,
    Emitter<MantraPlayerState> emit,
  ) async {
    final nextMantra = state.mantras[index];
    _forceSpeechForCurrent = nextMantra.isCustom && !nextMantra.hasLocalAudio;
    emit(state.copyWith(currentIndex: index));
    await _playbackRepository.playMantra(
      nextMantra,
      speed: state.speed,
      repeatTarget: state.repeatTarget,
      forceSpeech: _forceSpeechForCurrent,
    );
  }

  Future<void> _onSeek(
    MantraPlayerSeekRequested event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.seek(event.position);
  }

  Future<void> _onSpeedSelected(
    MantraPlayerSpeedSelected event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.setSpeed(event.speed);
  }

  Future<void> _onRepeatSelected(
    MantraPlayerRepeatSelected event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.setRepeatTarget(event.repeatTarget);
  }

  Future<void> _onAppBackgrounded(
    MantraPlayerAppBackgrounded event,
    Emitter<MantraPlayerState> emit,
  ) async {
    await _playbackRepository.handleAppBackgrounded();
  }

  void _onSnapshotUpdated(
    MantraPlayerSnapshotUpdated event,
    Emitter<MantraPlayerState> emit,
  ) {
    emit(state.copyWith(snapshot: event.snapshot));
  }

  @override
  Future<void> close() async {
    await _snapshotSub?.cancel();
    // Leaving the Player screen stops playback calmly so audio never plays
    // unseen without controls or a mini-player.
    await _playbackRepository.stop();
    return super.close();
  }
}
