import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:harishiva/app/models/mantra.dart';
import 'package:harishiva/app/models/playback_state.dart';
import 'package:harishiva/app/repositories/mantra_playback_repository.dart';
import 'package:harishiva/main.dart';

class _TestPlaybackRepository implements MantraPlaybackRepository {
  final _controller = StreamController<PlaybackSnapshot>.broadcast();
  PlaybackSnapshot _snapshot = const PlaybackSnapshot();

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
    _emit(_snapshot.copyWith(activeMantra: mantra));
  }

  @override
  Future<void> playMantra(
    Mantra mantra, {
    double? speed,
    int? repeatTarget,
    bool forceSpeech = false,
  }) async {
    final target = repeatTarget ?? _snapshot.repeatTarget;
    _emit(
      PlaybackSnapshot(
        activeMantra: mantra,
        mode: PlaybackSourceMode.speech,
        status: PlaybackStatus.playing,
        speed: speed ?? _snapshot.speed,
        repeatTarget: target,
        currentRepeat: 1,
        voiceLabel: 'Hindi voice',
      ),
    );
  }

  @override
  Future<void> pause() async =>
      _emit(_snapshot.copyWith(status: PlaybackStatus.paused));

  @override
  Future<void> resume() async =>
      _emit(_snapshot.copyWith(status: PlaybackStatus.playing));

  @override
  Future<void> stop() async =>
      _emit(_snapshot.copyWith(status: PlaybackStatus.idle, currentRepeat: 1));

  @override
  Future<void> seek(Duration position) async {}

  @override
  Future<void> setSpeed(double speed) async =>
      _emit(_snapshot.copyWith(speed: speed));

  @override
  Future<void> setRepeatTarget(int repeatTarget) async => _emit(
        _snapshot.copyWith(
          repeatTarget: repeatTarget,
          currentRepeat: _snapshot.currentRepeat.clamp(1, repeatTarget),
        ),
      );

  @override
  Future<void> clearNotice() async =>
      _emit(_snapshot.copyWith(clearNotice: true));

  @override
  Future<void> handleAppBackgrounded() async => pause();

  void dispose() => _controller.close();
}

void main() {
  testWidgets('Naam Jap renders Jap screen and switches tabs', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    final playbackRepo = _TestPlaybackRepository();
    addTearDown(playbackRepo.dispose);

    await tester.pumpWidget(NaamJapApp(playbackRepository: playbackRepo));
    await tester.pumpAndSettle();

    // Jap tab initial state
    expect(find.text('54'), findsOneWidget);
    expect(find.text('of 108 beads'), findsOneWidget);

    // Tap to chant increments bead count to 55
    await tester.tap(find.text('Tap to chant'));
    await tester.pumpAndSettle();
    expect(find.text('55'), findsOneWidget);

    // Switch to Mantras tab
    await tester.tap(find.text('Mantras'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a sacred chant for your daily jap'), findsOneWidget);

    // Switch to Progress tab
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('This week'), findsOneWidget);

    // Switch to Month & Year tabs
    await tester.tap(find.text('Month'));
    await tester.pumpAndSettle();
    expect(find.text('December'), findsOneWidget);

    await tester.tap(find.text('Year'));
    await tester.pumpAndSettle();
    expect(find.text('2026 practice'), findsOneWidget);

    // Switch to Settings tab, scroll to Theme & toggle Dark mode
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Google Drive backup'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Dark'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('Jap, Mantra Player, and Repeat work on small phone',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 740));
    final playbackRepo = _TestPlaybackRepository();
    addTearDown(playbackRepo.dispose);

    await tester.pumpWidget(NaamJapApp(playbackRepository: playbackRepo));
    await tester.pumpAndSettle();

    expect(find.text('54'), findsOneWidget);

    // Undo bead works
    await tester.tap(find.bySemanticsLabel('Undo last bead'));
    await tester.pumpAndSettle();
    expect(find.text('53'), findsOneWidget);

    // Reset dialog flow
    await tester.tap(find.bySemanticsLabel('Reset current mala'));
    await tester.pumpAndSettle();
    expect(find.text('Reset current mala?'), findsOneWidget);
    await tester.tap(find.text('Reset to 0'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);

    // Open Mantra Player from Mantras tab
    await tester.tap(find.text('Mantras'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Gayatri Mantra'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Play Gayatri Mantra'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('Now chanting'), findsOneWidget);
    expect(find.text('1 of 108'), findsOneWidget);

    // Repeat pill switches header counter
    await tester.ensureVisible(find.text('21'));
    await tester.pump();
    await tester.tap(find.text('21'));
    await tester.pump();
    expect(find.text('1 of 21'), findsOneWidget);
  });
}
