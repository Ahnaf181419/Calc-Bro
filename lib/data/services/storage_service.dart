import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/semester.dart';

class StorageService {
  static const String _semestersKey = 'cgpa_tracker_semesters';

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<List<Semester>> loadSemesters() async {
    if (_prefs == null) await init();

    final String? jsonString = _prefs!.getString(_semestersKey);
    if (jsonString == null || jsonString.isEmpty) return [];

    try {
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((e) => Semester.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<bool> saveSemesters(List<Semester> semesters) async {
    if (_prefs == null) await init();

    try {
      final jsonList = semesters.map((s) => s.toJson()).toList();
      final jsonString = json.encode(jsonList);
      return await _prefs!.setString(_semestersKey, jsonString);
    } catch (e) {
      return false;
    }
  }

  static Future<bool> clearAllData() async {
    if (_prefs == null) await init();
    return await _prefs!.remove(_semestersKey);
  }
}
