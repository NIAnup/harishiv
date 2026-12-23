import '../models/mantra.dart';
import '../models/playback_state.dart';
import '../services/audio_service.dart';

/// Repository facade so ViewModels never interact with [AudioService] directly.
abstract class MantraPlaybackRepository {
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
  Future<void> handleAppBackgrounded();
}

class DefaultMantraPlaybackRepository implements MantraPlaybackRepository {
  DefaultMantraPlaybackRepository({required AudioService audioService})
      : _audioService = audioService;

  final AudioService _audioService;

  @override
  Stream<PlaybackSnapshot> get snapshotStream => _audioService.snapshotStream;

  @override
  PlaybackSnapshot get currentSnapshot => _audioService.currentSnapshot;

  @override
  Future<void> prepareMantra(Mantra mantra, {bool preferSpeech = false}) =>
      _audioService.prepareMantra(mantra, preferSpeech: preferSpeech);

  @override
  Future<void> playMantra(
    Mantra mantra, {
    double? speed,
    int? repeatTarget,
    bool forceSpeech = false,
  }) =>
      _audioService.playMantra(
        mantra,
        speed: speed,
        repeatTarget: repeatTarget,
        forceSpeech: forceSpeech,
      );

  @override
  Future<void> pause() => _audioService.pause();

  @override
  Future<void> resume() => _audioService.resume();

  @override
  Future<void> stop() => _audioService.stop();

  @override
  Future<void> seek(Duration position) => _audioService.seek(position);

  @override
  Future<void> setSpeed(double speed) => _audioService.setSpeed(speed);

  @override
  Future<void> setRepeatTarget(int repeatTarget) =>
      _audioService.setRepeatTarget(repeatTarget);

  @override
  Future<void> clearNotice() => _audioService.clearNotice();

  @override
  Future<void> handleAppBackgrounded() => _audioService.handleAppBackgrounded();
}
