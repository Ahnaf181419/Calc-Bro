import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';

class CgpaProvider extends ChangeNotifier {
  final CgpaRepository _repository;

  List<Semester> _semesters = [];
  bool _isLoading = true;
  bool _isFirstRun = false;
  String? _error;
  final Completer<void> _initCompleter = Completer<void>();

  List<Semester> get semesters => _semesters;
  bool get isLoading => _isLoading;
  bool get isFirstRun => _isFirstRun;
  String? get error => _error;
  Future<void> get initialized => _initCompleter.future;

  int get totalSemesters => _semesters.length;

  double get totalCredits {
    return _semesters.fold(0.0, (sum, sem) => sum + sem.totalCredits);
  }

  double get totalQualityPoints {
    return _semesters.fold(0.0, (sum, sem) => sum + sem.totalQualityPoints);
  }

  double get cgpa {
    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  List<double> get semesterGpas {
    return _semesters.map((s) => s.gpa).toList();
  }

  CgpaProvider({required CgpaRepository repository})
      : _repository = repository {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
      _semesters = _repository.semesters.toList();

      if (_semesters.isEmpty) {
        _isFirstRun = true;
        await _repository.loadSampleData();
        _semesters = _repository.semesters.toList();
      }
    } catch (e) {
      _error = 'Failed to load data. Please restart the app.';
    } finally {
      _isLoading = false;
      _initCompleter.complete();
      notifyListeners();
    }
  }

  Semester? getSemesterById(String id) {
    return _repository.getSemesterById(id);
  }

  Future<void> addSemester(String name) async {
    try {
      await _repository.addSemester(name);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add semester.';
      notifyListeners();
    }
  }

  Future<void> restoreSemester(Semester semester) async {
    try {
      await _repository.restoreSemester(semester);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to restore semester.';
      notifyListeners();
    }
  }

  Future<void> removeSemester(String semesterId) async {
    try {
      await _repository.removeSemester(semesterId);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to remove semester.';
      notifyListeners();
    }
  }

  Future<void> updateSemesterName(String semesterId, String newName) async {
    try {
      await _repository.updateSemesterName(semesterId, newName);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update semester.';
      notifyListeners();
    }
  }

  Future<void> addCourse(String semesterId, Course course) async {
    try {
      await _repository.addCourse(semesterId, course);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add course.';
      notifyListeners();
    }
  }

  Future<void> updateCourse(String semesterId, Course updatedCourse) async {
    try {
      await _repository.updateCourse(semesterId, updatedCourse);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update course.';
      notifyListeners();
    }
  }

  Future<void> removeCourse(String semesterId, String courseId) async {
    try {
      await _repository.removeCourse(semesterId, courseId);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to remove course.';
      notifyListeners();
    }
  }

  Future<void> toggleClearanceMode(String semesterId, String courseId) async {
    try {
      await _repository.toggleClearanceMode(semesterId, courseId);
      _semesters = _repository.semesters.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to toggle clearance mode.';
      notifyListeners();
    }
  }

  double calculateRequiredGpa({
    required double targetCgpa,
    required double nextSemesterCredits,
  }) {
    if (nextSemesterCredits == 0) return 0.0;

    final totalCreditsAfter = totalCredits + nextSemesterCredits;
    final targetTotalQp = targetCgpa * totalCreditsAfter;
    final requiredQp = targetTotalQp - totalQualityPoints;
    final requiredGpa = requiredQp / nextSemesterCredits;

    return requiredGpa;
  }

  Future<void> clearAllData() async {
    await _repository.clearAllData();
    _semesters = _repository.semesters.toList();
    notifyListeners();
  }

  Future<void> clearCgpaData() async {
    await _repository.clearCgpaData();
    _semesters = _repository.semesters.toList();
    notifyListeners();
  }
}
