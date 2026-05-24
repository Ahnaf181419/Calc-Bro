import 'package:calc_bro/data/models/study_session.dart';
import 'package:calc_bro/data/models/pomodoro_settings.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for study timer sessions and Pomodoro settings.
// Tracks focus sessions and computes the user's study streak.
class StudyRepository {
  final StorageService _storageService;
  List<StudySession> _sessions = [];
  PomodoroSettings _settings = const PomodoroSettings();

  StudyRepository({required StorageService storageService})
      : _storageService = storageService;

  List<StudySession> get sessions => List.unmodifiable(_sessions);
  PomodoroSettings get settings => _settings;

  Future<void> loadData() async {
    final sessionsResult = await _storageService.loadStudySessions();
    final settingsResult = await _storageService.loadPomodoroSettings();
    _sessions = sessionsResult;
    _settings = settingsResult;
  }

  Future<void> addSession(StudySession session) async {
    _sessions.add(session);
    await _saveSessions();
  }

  Future<void> updateSettings(PomodoroSettings settings) async {
    _settings = settings;
    await _storageService.savePomodoroSettings(settings);
  }

  List<StudySession> getSessionsForDate(DateTime date) {
    return _sessions.where((s) {
      return s.startTime.year == date.year &&
          s.startTime.month == date.month &&
          s.startTime.day == date.day;
    }).toList();
  }

  List<StudySession> getSessionsForWeek(DateTime weekStart) {
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final weekEnd = start.add(const Duration(days: 7));
    return _sessions.where((s) {
      final sessionDate = DateTime(
        s.startTime.year,
        s.startTime.month,
        s.startTime.day,
      );
      return !sessionDate.isBefore(start) && sessionDate.isBefore(weekEnd);
    }).toList();
  }

  List<StudySession> getSessionsForDateRange(DateTime start, DateTime end) {
    final rangeStart = DateTime(start.year, start.month, start.day);
    final rangeEnd = DateTime(end.year, end.month, end.day);
    return _sessions.where((s) {
      final sessionDate = DateTime(
        s.startTime.year,
        s.startTime.month,
        s.startTime.day,
      );
      return !sessionDate.isBefore(rangeStart) && !sessionDate.isAfter(rangeEnd);
    }).toList();
  }

  List<StudySession> getAllSessions() => List.unmodifiable(_sessions);

  // Computes the current study streak (consecutive days with at least one focus session).
  // Resets if no session today or yesterday.
  int getStudyStreak() {
    if (_sessions.isEmpty) return 0;

    // Only focus sessions count toward the streak.
    final focusSessions =
        _sessions.where((s) => s.type == SessionType.focus).toList();
    if (focusSessions.isEmpty) return 0;

    final daysWithFocus = <DateTime>{};
    for (final session in focusSessions) {
      daysWithFocus.add(DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      ));
    }

    final sortedDays = daysWithFocus.toList()..sort((a, b) => b.compareTo(a));

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    // Streak is broken if the most recent study day isn't today or yesterday.
    if (sortedDays.first != today && sortedDays.first != yesterday) {
      return 0;
    }

    // Walk backward through consecutive days.
    int streak = 1;
    DateTime current = sortedDays.first;
    for (int i = 1; i < sortedDays.length; i++) {
      final expected = current.subtract(const Duration(days: 1));
      if (sortedDays[i] == expected) {
        streak++;
        current = sortedDays[i];
      } else {
        break;
      }
    }

    return streak;
  }

  Future<void> _saveSessions() async {
    await _storageService.saveStudySessions(_sessions);
  }
}
