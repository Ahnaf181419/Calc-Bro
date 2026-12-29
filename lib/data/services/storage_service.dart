import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/subject_note.dart';
import 'package:calc_bro/data/models/university_profile.dart';
import 'package:calc_bro/data/models/flashcard_deck.dart';
import 'package:calc_bro/data/models/flashcard.dart';
import 'package:calc_bro/data/models/study_session.dart';
import 'package:calc_bro/data/models/pomodoro_settings.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/models/campus_plan_preferences.dart';

// Persistence layer using SharedPreferences.
// Each entity type is serialized to JSON and stored under its own key.
// Schema versioning is handled via _migrateIfNeeded() for forward compatibility.
class StorageService {
  // SharedPreferences keys for each data entity.
  static const String semestersKey = 'cgpa_tracker_semesters';
  static const String examsKey = 'cgpa_tracker_exams';
  static const String examTypesKey = 'cgpa_tracker_exam_types';
  static const String profileKey = 'studybro_university_profile';
  static const String onboardingKey = 'studybro_onboarding_completed';
  static const String notesKey = 'studybro_notes';
  static const String tasksKey = 'studybro_tasks';
  static const String _tasksKey = tasksKey;
  static const String studySessionsKey = 'studybro_study_sessions';
  static const String pomodoroSettingsKey = 'studybro_pomodoro_settings';
  static const String flashcardDecksKey = 'studybro_flashcard_decks';
  static const String flashcardsKey = 'studybro_flashcards';
  static const String scheduleKey = 'studybro_schedule';
  static const String campusPlanKey = 'studybro_campus_plan_preferences';
  static const String _schemaVersionKey = 'cgpa_tracker_schema_version';

  // Private aliases used internally.
  static const String _semestersKey = semestersKey;
  static const String _examsKey = examsKey;
  static const String _examTypesKey = examTypesKey;

  SharedPreferences? _prefs;

  // Must be called once before any load/save operation.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    await _migrateIfNeeded();
  }

  // Runs schema migrations based on a stored version number.
  // Version 2: ensures a default AUST profile and onboarding flag exist.
  Future<void> _migrateIfNeeded() async {
    final version = _prefs!.getInt(_schemaVersionKey) ?? 0;
    if (version < 2) {
      final hasProfile = _prefs!.containsKey(profileKey);
      if (!hasProfile) {
        final profile = GradingPresets.getById('aust').toProfile('AUST');
        final profileJson = json.encode(profile.toJson());
        await _prefs!.setString(profileKey, profileJson);
      }
      if (!_prefs!.containsKey(onboardingKey)) {
        await _prefs!.setBool(onboardingKey, true);
      }
      await _prefs!.setInt(_schemaVersionKey, 2);
    }
  }

  bool get isOnboardingCompleted =>
      _prefs?.getBool(onboardingKey) ?? false;

  Future<void> setOnboardingCompleted() async {
    _ensureInitialized();
    await _prefs!.setBool(onboardingKey, true);
  }

  // ┌─ Profile ────────────────────────────────────────────

  Future<UniversityProfile?> loadProfile() async {
    _ensureInitialized();
    try {
      final jsonString = _prefs!.getString(profileKey);
      if (jsonString == null || jsonString.isEmpty) return null;
      return UniversityProfile.fromJson(
          json.decode(jsonString) as Map<String, dynamic>);
    } catch (e) {
      debugPrint('StorageService: Failed to load profile - $e');
      return null;
    }
  }

  Future<bool> saveProfile(UniversityProfile profile) async {
    _ensureInitialized();
    try {
      final jsonString = json.encode(profile.toJson());
      return await _prefs!.setString(profileKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save profile - $e');
      return false;
    }
  }

  // ┌─ Semesters (CGPA) ───────────────────────────────────

  Future<List<Semester>> loadSemesters() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(_semestersKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => Semester.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load semesters - $e');
      return [];
    }
  }

  Future<bool> saveSemesters(List<Semester> semesters) async {
    _ensureInitialized();

    try {
      final jsonList = semesters.map((s) => s.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(_semestersKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save semesters - $e');
      return false;
    }
  }

  // ┌─ Exams ──────────────────────────────────────────────

  Future<List<Exam>> loadExams() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(_examsKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => Exam.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load exams - $e');
      return [];
    }
  }

  Future<bool> saveExams(List<Exam> exams) async {
    _ensureInitialized();

    try {
      final jsonList = exams.map((e) => e.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(_examsKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save exams - $e');
      return false;
    }
  }

  // ┌─ Exam Types ─────────────────────────────────────────

  Future<List<ExamType>> loadExamTypes() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(_examTypesKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => ExamType.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load exam types - $e');
      return [];
    }
  }

  Future<bool> saveExamTypes(List<ExamType> examTypes) async {
    _ensureInitialized();

    try {
      final jsonList = examTypes.map((e) => e.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(_examTypesKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save exam types - $e');
      return false;
    }
  }

  // ┌─ Flashcards ─────────────────────────────────────────

  Future<List<FlashcardDeck>> loadFlashcardDecks() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(flashcardDecksKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => FlashcardDeck.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load flashcard decks - $e');
      return [];
    }
  }

  Future<bool> saveFlashcardDecks(List<FlashcardDeck> decks) async {
    _ensureInitialized();

    try {
      final jsonList = decks.map((d) => d.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(flashcardDecksKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save flashcard decks - $e');
      return false;
    }
  }

  Future<List<Flashcard>> loadFlashcards() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(flashcardsKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => Flashcard.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load flashcards - $e');
      return [];
    }
  }

  Future<bool> saveFlashcards(List<Flashcard> cards) async {
    _ensureInitialized();

    try {
      final jsonList = cards.map((c) => c.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(flashcardsKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save flashcards - $e');
      return false;
    }
  }

  // ┌─ Tasks ──────────────────────────────────────────────

  Future<List<TaskItem>> loadTasks() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(_tasksKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => TaskItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load tasks - $e');
      return [];
    }
  }

  Future<bool> saveTasks(List<TaskItem> tasks) async {
    _ensureInitialized();

    try {
      final jsonList = tasks.map((t) => t.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(_tasksKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save tasks - $e');
      return false;
    }
  }

  // ┌─ Study Sessions (Timer) ─────────────────────────────

  Future<List<StudySession>> loadStudySessions() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(studySessionsKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => StudySession.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load study sessions - $e');
      return [];
    }
  }

  Future<bool> saveStudySessions(List<StudySession> sessions) async {
    _ensureInitialized();

    try {
      final jsonList = sessions.map((s) => s.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(studySessionsKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save study sessions - $e');
      return false;
    }
  }

  // ┌─ Pomodoro Settings ──────────────────────────────────

  Future<PomodoroSettings> loadPomodoroSettings() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(pomodoroSettingsKey);
      if (jsonString == null || jsonString.isEmpty) {
        return const PomodoroSettings();
      }
      return PomodoroSettings.fromJson(
          json.decode(jsonString) as Map<String, dynamic>);
    } catch (e) {
      debugPrint('StorageService: Failed to load pomodoro settings - $e');
      return const PomodoroSettings();
    }
  }

  Future<bool> savePomodoroSettings(PomodoroSettings settings) async {
    _ensureInitialized();

    try {
      final jsonString = json.encode(settings.toJson());
      return await _prefs!.setString(pomodoroSettingsKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save pomodoro settings - $e');
      return false;
    }
  }

  // ┌─ Notes ──────────────────────────────────────────────

  Future<List<SubjectNote>> loadNotes() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(notesKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => SubjectNote.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load notes - $e');
      return [];
    }
  }

  Future<bool> saveNotes(List<SubjectNote> notes) async {
    _ensureInitialized();

    try {
      final jsonList = notes.map((n) => n.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(notesKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save notes - $e');
      return false;
    }
  }

  // ┌─ Schedule ───────────────────────────────────────────

  Future<List<ScheduleEntry>> loadScheduleEntries() async {
    _ensureInitialized();

    try {
      final jsonString = _prefs!.getString(scheduleKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => ScheduleEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService: Failed to load schedule entries - $e');
      return [];
    }
  }

  Future<bool> saveScheduleEntries(List<ScheduleEntry> entries) async {
    _ensureInitialized();

    try {
      final jsonList = entries.map((e) => e.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(scheduleKey, jsonString);
    } catch (e) {
      debugPrint('StorageService: Failed to save schedule entries - $e');
      return false;
    }
  }

  Future<CampusPlanPreferences> loadCampusPlanPreferences() async {
    _ensureInitialized();
    try {
      final raw = _prefs!.getString(campusPlanKey);
      if (raw == null) return const CampusPlanPreferences();
      return CampusPlanPreferences.fromJson(
        json.decode(raw) as Map<String, dynamic>,
      );
    } catch (e) {
      debugPrint('StorageService: Failed to load campus plan preferences - $e');
      return const CampusPlanPreferences();
    }
  }

  Future<bool> saveCampusPlanPreferences(CampusPlanPreferences preferences) async {
    _ensureInitialized();
    try {
      return await _prefs!.setString(
        campusPlanKey,
        json.encode(preferences.toJson()),
      );
    } catch (e) {
      debugPrint('StorageService: Failed to save campus plan preferences - $e');
      return false;
    }
  }

  // ┌─ Utilities ──────────────────────────────────────────

  // Removes all app data from SharedPreferences.
  Future<bool> clearAllData() async {
    _ensureInitialized();
    await _prefs!.remove(_semestersKey);
    await _prefs!.remove(_examsKey);
    await _prefs!.remove(_examTypesKey);
    await _prefs!.remove(notesKey);
    await _prefs!.remove(studySessionsKey);
    await _prefs!.remove(pomodoroSettingsKey);
    await _prefs!.remove(scheduleKey);
    await _prefs!.remove(campusPlanKey);
    return true;
  }

  // Clears only CGPA/semester data.
  Future<bool> clearCgpaData() async {
    _ensureInitialized();
    await _prefs!.remove(_semestersKey);
    return true;
  }

  Future<bool> hasKey(String key) async {
    _ensureInitialized();
    return _prefs!.containsKey(key);
  }

  void _ensureInitialized() {
    if (_prefs == null) {
      throw StateError(
        'StorageService not initialized. Call init() first.',
      );
    }
  }
}
