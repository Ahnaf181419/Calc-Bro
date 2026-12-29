import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/models/campus_plan_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for the weekly class/lab/study schedule.
// Provides queries by day, next upcoming entry, and conflict detection.
class ScheduleRepository {
  final StorageService _storageService;
  List<ScheduleEntry> _entries = [];

  ScheduleRepository({required StorageService storageService})
      : _storageService = storageService;

  List<ScheduleEntry> get entries => List.unmodifiable(_entries);

  Future<CampusPlanPreferences> loadCampusPlanPreferences() =>
      _storageService.loadCampusPlanPreferences();

  Future<bool> saveCampusPlanPreferences(CampusPlanPreferences preferences) =>
      _storageService.saveCampusPlanPreferences(preferences);

  Future<void> loadData() async {
    _entries = await _storageService.loadScheduleEntries();
  }

  Future<void> addEntry(ScheduleEntry entry) async {
    _entries.add(entry);
    await _saveEntries();
  }

  Future<void> updateEntry(ScheduleEntry entry) async {
    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index != -1) {
      _entries[index] = entry;
      await _saveEntries();
    }
  }

  Future<void> deleteEntry(String id) async {
    _entries.removeWhere((e) => e.id == id);
    await _saveEntries();
  }

  // Returns entries for a specific day, sorted by start time.
  List<ScheduleEntry> getEntriesForDay(int dayOfWeek) {
    return _entries
        .where((e) => e.dayOfWeek == dayOfWeek)
        .toList()
      ..sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
  }

  List<ScheduleEntry> getEntriesForToday() {
    final today = DateTime.now().weekday;
    return getEntriesForDay(today);
  }

  // Finds the next schedule entry relative to now.
  // First checks today for upcoming entries, then future days.
  ScheduleEntry? getNextEntry() {
    final now = DateTime.now();
    final todayMinutes = now.hour * 60 + now.minute;
    final todayEntries = getEntriesForDay(now.weekday);

    for (final entry in todayEntries) {
      if (entry.startMinutes > todayMinutes) return entry;
    }

    for (int i = 1; i <= 7; i++) {
      final day = ((now.weekday - 1 + i) % 7) + 1;
      final dayEntries = getEntriesForDay(day);
      if (dayEntries.isNotEmpty) return dayEntries.first;
    }

    return null;
  }

  // Checks if a new entry would overlap with any existing entry on the same day.
  bool hasConflict(ScheduleEntry entry) {
    final dayEntries = getEntriesForDay(entry.dayOfWeek);
    for (final existing in dayEntries) {
      if (existing.id == entry.id) continue;
      if (entry.startMinutes < existing.endMinutes &&
          entry.endMinutes > existing.startMinutes) {
        return true;
      }
    }
    return false;
  }

  // All entries sorted by day then start time.
  List<ScheduleEntry> getAllEntries() {
    return List.from(_entries)
      ..sort((a, b) {
        final dayCompare = a.dayOfWeek.compareTo(b.dayOfWeek);
        if (dayCompare != 0) return dayCompare;
        return a.startMinutes.compareTo(b.startMinutes);
      });
  }

  Future<void> _saveEntries() async {
    await _storageService.saveScheduleEntries(_entries);
  }
}
