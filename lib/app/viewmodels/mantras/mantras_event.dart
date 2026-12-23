import 'package:equatable/equatable.dart';

sealed class MantrasEvent extends Equatable {
  const MantrasEvent();

  @override
  List<Object?> get props => [];
}

final class MantrasLoaded extends MantrasEvent {
  const MantrasLoaded();
}

final class MantrasSelected extends MantrasEvent {
  const MantrasSelected(this.mantraId);
  final String mantraId;

  @override
  List<Object?> get props => [mantraId];
}

final class MantrasCustomAdded extends MantrasEvent {
  const MantrasCustomAdded({
    required this.title,
    required this.mantraText,
    this.transliteration,
    this.meaning,
    this.sourceAudioPath,
    this.audioFileName,
  });

  final String title;
  final String mantraText;
  final String? transliteration;
  final String? meaning;
  final String? sourceAudioPath;
  final String? audioFileName;

  @override
  List<Object?> get props => [
        title,
        mantraText,
        transliteration,
        meaning,
        sourceAudioPath,
        audioFileName,
      ];
}

final class MantrasCustomUpdated extends MantrasEvent {
  const MantrasCustomUpdated({
    required this.id,
    required this.title,
    required this.mantraText,
    this.transliteration,
    this.meaning,
    this.sourceAudioPath,
    this.audioFileName,
    this.removeAudio = false,
  });

  final String id;
  final String title;
  final String mantraText;
  final String? transliteration;
  final String? meaning;
  final String? sourceAudioPath;
  final String? audioFileName;
  final bool removeAudio;

  @override
  List<Object?> get props => [
        id,
        title,
        mantraText,
        transliteration,
        meaning,
        sourceAudioPath,
        audioFileName,
        removeAudio,
      ];
}

final class MantrasCustomDeleted extends MantrasEvent {
  const MantrasCustomDeleted(this.id);
  final String id;

  @override
  List<Object?> get props => [id];
}
