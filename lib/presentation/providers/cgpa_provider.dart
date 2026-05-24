import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';

// ChangeNotifier provider for CGPA/semester state.
// Uses a Completer pattern to signal when initial data loading is complete.
// Used as a ChangeNotifierProxyProvider in app.dart to react to grading scale changes.
class CgpaProvider extends ChangeNotifier {
  final CgpaRepository _repository;
  Map<String, double> _gradingScale;

  List<Semester> _semesters = [];
  bool _isLoading = true;
  String? _error;
  // Completer that resolves once _loadData finishes.
  // UI screens can await this to know when data is ready.
  final Completer<void> _initCompleter = Completer<void>();

  List<Semester> get semesters => _semesters;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Future<void> get initialized => _initCompleter.future;

  int get totalSemesters => _semesters.length;

  double get totalCredits {
    return _semesters.fold(
        0.0, (sum, sem) => sum + sem.totalCredits(_gradingScale));
  }

  double get totalQualityPoints {
    return _semesters.fold(
        0.0, (sum, sem) => sum + sem.totalQualityPoints(_gradingScale));
  }

  // Cumulative CGPA across all semesters.
  double get cgpa {
    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  List<double> get semesterGpas {
    return _semesters.map((s) => s.gpa(_gradingScale)).toList();
  }

  Map<String, double> get gradingScale => _gradingScale;

  CgpaProvider({
    required CgpaRepository repository,
    required Map<String, double> gradingScale,
  })  : _repository = repository,
        _gradingScale = gradingScale {
    _loadData();
  }

  // Called by the ProxyProvider when the profile's grading scale changes.
  void updateGradingScale(Map<String, double> scale) {
    _gradingScale = scale;
    notifyListeners();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
      _semesters = _repository.semesters.toList();
    } catch (e) {
      _error = 'Failed to load data. Please restart the app.';
    } finally {
      _isLoading = false;
      _initCompleter.complete();
      notifyListeners();
    }
  }

  Future<void> loadSampleData() async {
    try {
      await _repository.loadSampleData(_gradingScale);
      _semesters = _repository.semesters.toList();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load sample data.';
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

  // Calculates the GPA needed in the next semester to reach a target CGPA.
  double calculateRequiredGpa({
    required double targetCgpa,
    required double nextSemesterCredits,
  }) {
    if (nextSemesterCredits == 0) return 0.0;

    final totalCreditsAfter = totalCredits + nextSemesterCredits;
    final targetTotalQp = targetCgpa * totalCreditsAfter;
    final requiredQp = targetTotalQp - totalQualityPoints;
    return requiredQp / nextSemesterCredits;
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
