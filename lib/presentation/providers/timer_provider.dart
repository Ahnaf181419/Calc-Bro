import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/study_session.dart';
import 'package:calc_bro/data/models/pomodoro_settings.dart';
import 'package:calc_bro/data/repositories/study_repository.dart';

// ChangeNotifier provider for the Pomodoro study timer.
// Manages timer state (running, paused, session type), tick counting,
// and automatic session-to-break transitions.
class TimerProvider extends ChangeNotifier {
  final StudyRepository _repository;

  bool _isRunning = false;
  bool _isPaused = false;
  SessionType _currentSessionType = SessionType.focus;
  int _remainingSeconds = 0;
  int _totalSeconds = 0;
  int _completedSessions = 0;
  String? _currentCourseCode;
  PomodoroSettings _settings = const PomodoroSettings();
  Timer? _timer;
  DateTime? _sessionStartTime;

  bool get isRunning => _isRunning;
  bool get isPaused => _isPaused;
  SessionType get currentSessionType => _currentSessionType;
  int get remainingSeconds => _remainingSeconds;
  int get completedSessions => _completedSessions;
  String? get currentCourseCode => _currentCourseCode;
  PomodoroSettings get settings => _settings;

  // Timer progress as a fraction (0.0 to 1.0).
  double get progress {
    if (_totalSeconds == 0) return 0.0;
    return 1.0 - (_remainingSeconds / _totalSeconds);
  }

  int get todayStudyMinutes {
    final todaySessions = _repository.getSessionsForDate(DateTime.now());
    return todaySessions
        .where((s) => s.type == SessionType.focus)
        .fold(0, (sum, s) => sum + s.durationMinutes);
  }

  int get todaySessionCount {
    final todaySessions = _repository.getSessionsForDate(DateTime.now());
    return todaySessions.where((s) => s.type == SessionType.focus).length;
  }

  int get currentStreak => _repository.getStudyStreak();

  int get weeklyStudyMinutes {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekSessions = _repository.getSessionsForWeek(weekStart);
    return weekSessions
        .where((s) => s.type == SessionType.focus)
        .fold(0, (sum, s) => sum + s.durationMinutes);
  }

  StudyRepository get repository => _repository;

  // How many focus sessions completed in the current Pomodoro cycle.
  int get sessionsInCycle =>
      _completedSessions % _settings.sessionsBeforeLongBreak;

  TimerProvider({required StudyRepository repository})
      : _repository = repository {
    _loadData();
  }

  Future<void> _loadData() async {
    await _repository.loadData();
    _settings = _repository.settings;
    notifyListeners();
  }

  void startSession({String? courseCode}) {
    _currentCourseCode = courseCode;
    _currentSessionType = SessionType.focus;
    _completedSessions = 0;
    _totalSeconds = _settings.focusDuration * 60;
    _remainingSeconds = _totalSeconds;
    _isRunning = true;
    _isPaused = false;
    _sessionStartTime = DateTime.now();
    _startTimer();
    notifyListeners();
  }

  void pauseSession() {
    if (!_isRunning || _isPaused) return;
    _isPaused = true;
    _timer?.cancel();
    notifyListeners();
  }

  void resumeSession() {
    if (!_isRunning || !_isPaused) return;
    _isPaused = false;
    _startTimer();
    notifyListeners();
  }

  void stopSession() {
    _timer?.cancel();
    _isRunning = false;
    _isPaused = false;
    _remainingSeconds = 0;
    _totalSeconds = 0;
    _sessionStartTime = null;
    notifyListeners();
  }

  void skipToNext() {
    _timer?.cancel();
    _completeCurrentSession();
    notifyListeners();
  }

  void updateSettings(PomodoroSettings newSettings) {
    _settings = newSettings;
    _repository.updateSettings(newSettings);
    notifyListeners();
  }

  void setCourseCode(String? code) {
    _currentCourseCode = code;
    notifyListeners();
  }

  // Ticks every second, decrementing the timer.
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _completeCurrentSession();
      }
    });
  }

  // Called when a focus or break session completes.
  // Records the session to the repository and transitions to the next type
  // (focus -> short/long break -> focus).
  void _completeCurrentSession() {
    if (_sessionStartTime != null && _currentSessionType == SessionType.focus) {
      final endTime = DateTime.now();
      final duration = endTime.difference(_sessionStartTime!).inMinutes;
      if (duration > 0) {
        final session = StudySession(
          courseCode: _currentCourseCode,
          startTime: _sessionStartTime!,
          endTime: endTime,
          durationMinutes: duration,
          type: _currentSessionType,
        );
        _repository.addSession(session);
      }
    }

    if (_currentSessionType == SessionType.focus) {
      _completedSessions++;
      if (_completedSessions % _settings.sessionsBeforeLongBreak == 0) {
        _currentSessionType = SessionType.longBreak;
        _totalSeconds = _settings.longBreakDuration * 60;
      } else {
        _currentSessionType = SessionType.shortBreak;
        _totalSeconds = _settings.shortBreakDuration * 60;
      }
    } else {
      _currentSessionType = SessionType.focus;
      _totalSeconds = _settings.focusDuration * 60;
    }

    _remainingSeconds = _totalSeconds;
    _sessionStartTime = DateTime.now();
    _isPaused = false;
    _startTimer();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
