import '../../models/mantra.dart';

/// Seed mantra catalog matching the Stitch screens.
///
/// Built-in mantras check their optional `audioAssetPath` first; if the file
/// is not bundled in `assets/audio/` yet, the player explains clearly and
/// offers device speech playback as an explicit fallback.
class MantraData {
  MantraData._();

  static const int beadsPerMala = 108;
  static const String defaultMantraId = 'shiva';

  static const List<Mantra> initialMantras = [
    Mantra(
      id: 'om',
      devanagari: 'ॐ',
      playerDevanagari: 'ॐ',
      title: 'Om',
      transliteration: 'Om',
      description:
          'The primordial sound of stillness, clarity, and universal awareness.',
      meaning:
          '“The sacred primordial vibration resting at the heart of stillness and awareness.”',
      audioAssetPath: 'assets/audio/om.mp3',
      durationSeconds: 18,
      artType: MantraArtType.mandalaCross,
    ),
    Mantra(
      id: 'shiva',
      devanagari: 'ॐ नमः शिवाय',
      playerDevanagari: 'ॐ नमः शिवाय',
      title: 'Om Namah Shivaya',
      transliteration: 'Om Namah Shivaya',
      description:
          'Panchakshari mantra bowing to the peaceful, auspicious inner Self.',
      meaning:
          '“I bow with humility to Shiva, the peaceful and auspicious consciousness within.”',
      audioAssetPath: 'assets/audio/om_namah_shivaya.mp3',
      durationSeconds: 26,
      artType: MantraArtType.lotus,
    ),
    Mantra(
      id: 'krishna',
      devanagari: 'हरे कृष्ण हरे कृष्ण\nकृष्ण कृष्ण हरे हरे',
      playerDevanagari:
          'हरे कृष्ण हरे कृष्ण कृष्ण कृष्ण हरे हरे\nहरे राम हरे राम राम राम हरे हरे',
      title: 'Hare Krishna Mahamantra',
      transliteration:
          'Hare Krishna Hare Krishna, Krishna Krishna Hare Hare, Hare Rama Hare Rama, Rama Rama Hare Hare',
      description:
          'Joyful devotional chant invoking love, grace, and remembrance.',
      meaning:
          '“O Lord, O Divine Grace, please engage my heart in loving remembrance and peace.”',
      audioAssetPath: 'assets/audio/hare_krishna.mp3',
      durationSeconds: 36,
      artType: MantraArtType.sunrise,
    ),
    Mantra(
      id: 'gayatri',
      devanagari: 'ॐ भूर्भुवः स्वः तत्सवितुर्वरेण्यं',
      playerDevanagari:
          'ॐ भूर्भुवः स्वः तत्सवितुर्वरेण्यं\nभर्गो देवस्य धीमहि धियो यो नः प्रचोदयात्',
      title: 'Gayatri Mantra',
      transliteration:
          'Om Bhur Bhuvah Svah, Tat Savitur Varenyam, Bhargo Devasya Dhimahi, Dhiyo Yo Nah Prachodayat',
      description:
          'Vedic dawn prayer for wisdom and luminous clarity of mind.',
      meaning:
          '“We meditate upon the radiant light of the Divine Creator; may that light illuminate our minds.”',
      audioAssetPath: 'assets/audio/gayatri.mp3',
      durationSeconds: 42,
      artType: MantraArtType.diya,
    ),
    Mantra(
      id: 'ram',
      devanagari: 'श्री राम जय राम जय जय राम',
      playerDevanagari: 'श्री राम जय राम जय जय राम',
      title: 'Shri Ram Jai Ram Jai Jai Ram',
      transliteration: 'Shri Ram Jai Ram Jai Jai Ram',
      description:
          'Gentle, rhythmic Ram Naam chant for steadiness and devotion.',
      meaning:
          '“Victory and reverence to Shri Ram, the embodiment of steadiness, dharma, and grace.”',
      audioAssetPath: 'assets/audio/shri_ram.mp3',
      durationSeconds: 30,
      artType: MantraArtType.mandalaConcentric,
    ),
  ];
}
