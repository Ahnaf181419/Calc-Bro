import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/repositories/schedule_repository.dart';

// ChangeNotifier provider for the weekly schedule.
// Exposes today's entries, the next upcoming entry, and conflict checking.
class ScheduleProvider extends ChangeNotifier {
  final ScheduleRepository _repository;

  bool _isLoading = true;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  List<ScheduleEntry> get entries => _repository.entries;
  List<ScheduleEntry> get entriesForToday => _repository.getEntriesForToday();
  ScheduleEntry? get nextEntry => _repository.getNextEntry();

  List<ScheduleEntry> entriesForDay(int day) =>
      _repository.getEntriesForDay(day);

  List<ScheduleEntry> get todaySchedule => _repository.getEntriesForToday();

  bool hasConflict(ScheduleEntry entry) => _repository.hasConflict(entry);

  ScheduleProvider({required ScheduleRepository repository})
      : _repository = repository {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
    } catch (e) {
      _error = 'Failed to load schedule data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addEntry(ScheduleEntry entry) async {
    try {
      await _repository.addEntry(entry);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add entry.';
      notifyListeners();
    }
  }

  Future<void> updateEntry(ScheduleEntry entry) async {
    try {
      await _repository.updateEntry(entry);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update entry.';
      notifyListeners();
    }
  }

  Future<void> deleteEntry(String id) async {
    try {
      await _repository.deleteEntry(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete entry.';
      notifyListeners();
    }
  }
}
