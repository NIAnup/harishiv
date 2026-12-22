import 'package:equatable/equatable.dart';

/// Decorative corner line-art style used on Mantra cards.
enum MantraArtType {
  mandalaCross,
  lotus,
  sunrise,
  diya,
  mandalaConcentric,
}

class Mantra extends Equatable {
  const Mantra({
    required this.id,
    required this.devanagari,
    required this.title,
    required this.description,
    this.playerDevanagari,
    this.transliteration,
    this.meaning,
    this.durationSeconds = 30,
    this.artType = MantraArtType.mandalaConcentric,
    this.isCustom = false,
  });

  final String id;
  final String devanagari;
  final String? playerDevanagari;
  final String title;
  final String? transliteration;
  final String description;
  final String? meaning;
  final int durationSeconds;
  final MantraArtType artType;
  final bool isCustom;

  String get displayPlayerDevanagari => playerDevanagari ?? devanagari;
  String get displayMeaning => meaning ?? description;

  @override
  List<Object?> get props => [
        id,
        devanagari,
        playerDevanagari,
        title,
        transliteration,
        description,
        meaning,
        durationSeconds,
        artType,
        isCustom,
      ];
}
