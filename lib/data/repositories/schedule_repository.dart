import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/services/storage_service.dart';

class ScheduleRepository {
  final StorageService _storageService;
  List<ScheduleEntry> _entries = [];

  ScheduleRepository({required StorageService storageService})
      : _storageService = storageService;

  List<ScheduleEntry> get entries => List.unmodifiable(_entries);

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
