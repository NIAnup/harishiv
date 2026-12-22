/// Empty service interface for mantra playback and gentle bead bell audio.
abstract class AudioService {
  Future<void> playBell();
  Future<void> playMantra(String mantraId, {double speed = 1.0});
  Future<void> pause();
  Future<void> setSpeed(double speed);
}
