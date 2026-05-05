import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/semester.dart';

class StorageService {
  static const String _semestersKey = 'cgpa_tracker_semesters';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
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

  Future<bool> clearAllData() async {
    _ensureInitialized();
    return await _prefs!.remove(_semestersKey);
  }

  void _ensureInitialized() {
    if (_prefs == null) {
      throw StateError(
        'StorageService not initialized. Call init() first.',
      );
    }
  }
}
