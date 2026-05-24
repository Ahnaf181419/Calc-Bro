import 'package:calc_bro/data/models/subject_note.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for user's study notes.
// Supports pinning, searching, and filtering by course code.
class NoteRepository {
  final StorageService _storageService;
  List<SubjectNote> _notes = [];

  NoteRepository({required StorageService storageService})
      : _storageService = storageService;

  List<SubjectNote> get notes => List.unmodifiable(_notes);

  SubjectNote? getNoteById(String id) {
    for (final note in _notes) {
      if (note.id == id) return note;
    }
    return null;
  }

  // Returns notes sorted: pinned first (by updatedAt desc), then unpinned.
  List<SubjectNote> getAllNotes() {
    final pinned = _notes.where((n) => n.isPinned).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final unpinned = _notes.where((n) => !n.isPinned).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return [...pinned, ...unpinned];
  }

  List<SubjectNote> getNotesByCourse(String code) {
    return _notes
        .where((n) =>
            n.courseCode != null &&
            n.courseCode!.toLowerCase() == code.toLowerCase())
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  // Searches notes by title, content, course code, or tags (case-insensitive).
  List<SubjectNote> searchNotes(String query) {
    final lowerQuery = query.toLowerCase();
    return _notes.where((n) {
      return n.title.toLowerCase().contains(lowerQuery) ||
          n.content.toLowerCase().contains(lowerQuery) ||
          n.courseCode?.toLowerCase().contains(lowerQuery) == true ||
          n.tags.any((t) => t.toLowerCase().contains(lowerQuery));
    }).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  List<String> getUniqueCourseCodes() {
    final codes = <String>{};
    for (final note in _notes) {
      if (note.courseCode != null && note.courseCode!.isNotEmpty) {
        codes.add(note.courseCode!);
      }
    }
    return codes.toList()..sort();
  }

  Future<void> loadData() async {
    _notes = await _storageService.loadNotes();
  }

  Future<void> addNote(SubjectNote note) async {
    _notes.add(note);
    await _saveNotes();
  }

  Future<void> updateNote(SubjectNote note) async {
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
      await _saveNotes();
    }
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    await _saveNotes();
  }

  Future<void> togglePin(String id) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notes[index] = _notes[index].copyWith(isPinned: !_notes[index].isPinned);
      await _saveNotes();
    }
  }

  Future<void> _saveNotes() async {
    await _storageService.saveNotes(_notes);
  }
}
