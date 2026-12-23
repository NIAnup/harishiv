import 'package:equatable/equatable.dart';

/// Decorative corner line-art style used on Mantra cards.
enum MantraArtType {
  mandalaCross,
  lotus,
  sunrise,
  diya,
  mandalaConcentric,
}

/// Core Mantra model for both built-in chants and user-created custom mantras.
class Mantra extends Equatable {
  const Mantra({
    required this.id,
    required this.devanagari,
    required this.title,
    required this.description,
    this.playerDevanagari,
    this.transliteration,
    this.meaning,
    this.audioAssetPath,
    this.localAudioPath,
    this.localAudioName,
    this.durationSeconds = 30,
    this.artType = MantraArtType.mandalaConcentric,
    this.isCustom = false,
  });

  final String id;

  /// Primary chant text displayed in the card header and Jap screen.
  final String devanagari;

  /// Optional fuller mantra text displayed in the Mantra Player screen.
  final String? playerDevanagari;

  /// Human-readable title (required for new custom mantras).
  final String title;

  /// Optional phonetic transliteration.
  final String? transliteration;

  /// Short subtitle / summary used on the Library card.
  final String description;

  /// Optional longer meaning shown in the Player screen.
  final String? meaning;

  /// Optional bundled audio asset path for built-in mantras.
  final String? audioAssetPath;

  /// Optional locally stored audio file path uploaded by the user (offline).
  final String? localAudioPath;

  /// Original display filename for an uploaded local audio file.
  final String? localAudioName;

  /// Nominal reference duration (only used when asset audio exists).
  final int durationSeconds;

  final MantraArtType artType;
  final bool isCustom;

  bool get hasLocalAudio =>
      localAudioPath != null && localAudioPath!.trim().isNotEmpty;

  String get displayPlayerDevanagari => playerDevanagari ?? devanagari;

  String get displayMeaning {
    final trimmedMeaning = meaning?.trim();
    if (trimmedMeaning != null && trimmedMeaning.isNotEmpty) {
      return trimmedMeaning;
    }
    return description;
  }

  String get displayTitle {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isNotEmpty) return trimmedTitle;
    return devanagari;
  }

  /// Text passed to device TTS when speaking aloud.
  String get speakableText {
    final primary = displayPlayerDevanagari.trim();
    if (primary.isNotEmpty) return primary;
    final trans = transliteration?.trim();
    if (trans != null && trans.isNotEmpty) return trans;
    return title.trim();
  }

  /// Detects Devanagari Unicode block (`U+0900`–`U+097F`).
  bool get containsDevanagari =>
      RegExp(r'[\u0900-\u097F]').hasMatch(speakableText);

  Mantra copyWith({
    String? id,
    String? devanagari,
    String? playerDevanagari,
    String? title,
    String? transliteration,
    String? description,
    String? meaning,
    String? audioAssetPath,
    String? localAudioPath,
    String? localAudioName,
    int? durationSeconds,
    MantraArtType? artType,
    bool? isCustom,
    bool clearTransliteration = false,
    bool clearMeaning = false,
    bool clearLocalAudio = false,
  }) {
    return Mantra(
      id: id ?? this.id,
      devanagari: devanagari ?? this.devanagari,
      playerDevanagari: playerDevanagari ?? this.playerDevanagari,
      title: title ?? this.title,
      transliteration: clearTransliteration
          ? null
          : (transliteration ?? this.transliteration),
      description: description ?? this.description,
      meaning: clearMeaning ? null : (meaning ?? this.meaning),
      audioAssetPath: audioAssetPath ?? this.audioAssetPath,
      localAudioPath:
          clearLocalAudio ? null : (localAudioPath ?? this.localAudioPath),
      localAudioName:
          clearLocalAudio ? null : (localAudioName ?? this.localAudioName),
      durationSeconds: durationSeconds ?? this.durationSeconds,
      artType: artType ?? this.artType,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'devanagari': devanagari,
      'playerDevanagari': playerDevanagari,
      'title': title,
      'transliteration': transliteration,
      'description': description,
      'meaning': meaning,
      'audioAssetPath': audioAssetPath,
      'localAudioPath': localAudioPath,
      'localAudioName': localAudioName,
      'durationSeconds': durationSeconds,
      'artType': artType.name,
      'isCustom': isCustom,
    };
  }

  factory Mantra.fromJson(Map<String, dynamic> json) {
    final artName = json['artType'] as String?;
    final resolvedArt = MantraArtType.values.firstWhere(
      (e) => e.name == artName,
      orElse: () => MantraArtType.mandalaConcentric,
    );
    return Mantra(
      id: (json['id'] as String?) ?? '',
      devanagari: (json['devanagari'] as String?) ?? '',
      playerDevanagari: json['playerDevanagari'] as String?,
      title: (json['title'] as String?) ?? '',
      transliteration: json['transliteration'] as String?,
      description: (json['description'] as String?) ??
          'Personal mantra for daily chanting.',
      meaning: json['meaning'] as String?,
      audioAssetPath: json['audioAssetPath'] as String?,
      localAudioPath: json['localAudioPath'] as String?,
      localAudioName: json['localAudioName'] as String?,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 30,
      artType: resolvedArt,
      isCustom: (json['isCustom'] as bool?) ?? true,
    );
  }

  @override
  List<Object?> get props => [
        id,
        devanagari,
        playerDevanagari,
        title,
        transliteration,
        description,
        meaning,
        audioAssetPath,
        localAudioPath,
        localAudioName,
        durationSeconds,
        artType,
        isCustom,
      ];
}
