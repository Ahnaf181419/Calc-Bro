import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';

class StorageService {
  static const String semestersKey = 'cgpa_tracker_semesters';
  static const String examsKey = 'cgpa_tracker_exams';
  static const String examTypesKey = 'cgpa_tracker_exam_types';
  static const String _schemaVersionKey = 'cgpa_tracker_schema_version';
  static const int _currentSchemaVersion = 1;

  static const String _semestersKey = semestersKey;
  static const String _examsKey = examsKey;
  static const String _examTypesKey = examTypesKey;

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    await _migrateIfNeeded();
  }

  Future<void> _migrateIfNeeded() async {
    final version = _prefs!.getInt(_schemaVersionKey) ?? 0;
    if (version < _currentSchemaVersion) {
      await _prefs!.setInt(_schemaVersionKey, _currentSchemaVersion);
    }
  }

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

  Future<bool> clearAllData() async {
    _ensureInitialized();
    await _prefs!.remove(_semestersKey);
    await _prefs!.remove(_examsKey);
    await _prefs!.remove(_examTypesKey);
    return true;
  }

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
