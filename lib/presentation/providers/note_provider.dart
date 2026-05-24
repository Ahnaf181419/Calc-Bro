import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/subject_note.dart';
import 'package:calc_bro/data/repositories/note_repository.dart';

// ChangeNotifier provider for study notes.
// Supports CRUD, pinning, and full-text search across title/content/tags.
class NoteProvider extends ChangeNotifier {
  final NoteRepository _repository;

  List<SubjectNote> _notes = [];
  bool _isLoading = true;
  String? _error;
  String _searchQuery = '';
  List<SubjectNote> _searchResults = [];

  NoteProvider({required NoteRepository repository})
      : _repository = repository {
    _loadData();
  }

  List<SubjectNote> get allNotes => _repository.getAllNotes();
  List<SubjectNote> get pinnedNotes =>
      _notes.where((n) => n.isPinned).toList();
  List<SubjectNote> get searchResults => _searchResults;
  List<String> get uniqueCourseCodes => _repository.getUniqueCourseCodes();
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  bool get isSearching => _searchQuery.isNotEmpty;

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
      _notes = _repository.notes.toList();
    } catch (e) {
      _error = 'Failed to load notes.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  SubjectNote? getNoteById(String id) => _repository.getNoteById(id);

  List<SubjectNote> getNotesByCourse(String code) =>
      _repository.getNotesByCourse(code);

  Future<void> addNote(SubjectNote note) async {
    try {
      await _repository.addNote(note);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to add note.';
      notifyListeners();
    }
  }

  Future<void> updateNote(SubjectNote note) async {
    try {
      await _repository.updateNote(note);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to update note.';
      notifyListeners();
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _repository.deleteNote(id);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to delete note.';
      notifyListeners();
    }
  }

  Future<void> togglePin(String id) async {
    try {
      await _repository.togglePin(id);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to toggle pin.';
      notifyListeners();
    }
  }

  void searchNotes(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _searchResults = [];
    } else {
      _searchResults = _repository.searchNotes(query);
    }
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchResults = [];
    notifyListeners();
  }

  void _refreshState() {
    _notes = _repository.notes.toList();
    if (_searchQuery.isNotEmpty) {
      _searchResults = _repository.searchNotes(_searchQuery);
    }
    notifyListeners();
  }
}
