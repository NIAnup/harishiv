import '../core/constants/mantra_data.dart';
import '../models/mantra.dart';

abstract class MantraRepository {
  List<Mantra> getMantras();
  String getSelectedMantraId();
  void selectMantra(String id);
  Mantra addCustomMantra({required String devanagariOrTitle, String? note});
}

/// Sample in-memory implementation for UI development.
class SampleMantraRepository implements MantraRepository {
  SampleMantraRepository()
      : _mantras = List<Mantra>.from(MantraData.initialMantras);

  final List<Mantra> _mantras;
  String _selectedId = 'shiva';

  @override
  List<Mantra> getMantras() => List.unmodifiable(_mantras);

  @override
  String getSelectedMantraId() => _selectedId;

  @override
  void selectMantra(String id) {
    _selectedId = id;
  }

  @override
  Mantra addCustomMantra({required String devanagariOrTitle, String? note}) {
    final trimmedNote = note?.trim();
    final mantra = Mantra(
      id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
      devanagari: devanagariOrTitle.trim(),
      title: '',
      description: (trimmedNote != null && trimmedNote.isNotEmpty)
          ? trimmedNote
          : 'Personal mantra for daily chanting.',
      durationSeconds: 30,
      artType: MantraArtType.mandalaConcentric,
      isCustom: true,
    );
    _mantras.add(mantra);
    return mantra;
  }
}
