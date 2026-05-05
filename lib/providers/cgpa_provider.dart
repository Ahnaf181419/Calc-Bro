import 'package:flutter/foundation.dart';
import '../models/semester.dart';
import '../models/course.dart';
import '../services/storage_service.dart';

class CgpaProvider extends ChangeNotifier {
  List<Semester> _semesters = [];
  bool _isLoading = true;

  List<Semester> get semesters => _semesters;
  bool get isLoading => _isLoading;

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

  CgpaProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();

    _semesters = await StorageService.loadSemesters();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveData() async {
    await StorageService.saveSemesters(_semesters);
  }

  Future<void> addSemester(String name) async {
    final semester = Semester(name: name);
    _semesters.add(semester);
    notifyListeners();
    await _saveData();
  }

  Future<void> removeSemester(String semesterId) async {
    _semesters.removeWhere((s) => s.id == semesterId);
    notifyListeners();
    await _saveData();
  }

  Future<void> updateSemesterName(String semesterId, String newName) async {
    final index = _semesters.indexWhere((s) => s.id == semesterId);
    if (index != -1) {
      _semesters[index] = _semesters[index].copyWith(name: newName);
      notifyListeners();
      await _saveData();
    }
  }

  Semester? getSemesterById(String id) {
    try {
      return _semesters.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addCourse(String semesterId, Course course) async {
    final index = _semesters.indexWhere((s) => s.id == semesterId);
    if (index != -1) {
      final updatedCourses = List<Course>.from(_semesters[index].courses)
        ..add(course);
      _semesters[index] = _semesters[index].copyWith(courses: updatedCourses);
      notifyListeners();
      await _saveData();
    }
  }

  Future<void> updateCourse(String semesterId, Course updatedCourse) async {
    final semIndex = _semesters.indexWhere((s) => s.id == semesterId);
    if (semIndex != -1) {
      final courseIndex = _semesters[semIndex]
          .courses
          .indexWhere((c) => c.id == updatedCourse.id);
      if (courseIndex != -1) {
        final updatedCourses = List<Course>.from(_semesters[semIndex].courses);
        updatedCourses[courseIndex] = updatedCourse;
        _semesters[semIndex] =
            _semesters[semIndex].copyWith(courses: updatedCourses);
        notifyListeners();
        await _saveData();
      }
    }
  }

  Future<void> removeCourse(String semesterId, String courseId) async {
    final semIndex = _semesters.indexWhere((s) => s.id == semesterId);
    if (semIndex != -1) {
      final updatedCourses = _semesters[semIndex]
          .courses
          .where((c) => c.id != courseId)
          .toList();
      _semesters[semIndex] =
          _semesters[semIndex].copyWith(courses: updatedCourses);
      notifyListeners();
      await _saveData();
    }
  }

  Future<void> toggleClearanceMode(String semesterId, String courseId) async {
    final semIndex = _semesters.indexWhere((s) => s.id == semesterId);
    if (semIndex != -1) {
      final courseIndex = _semesters[semIndex]
          .courses
          .indexWhere((c) => c.id == courseId);
      if (courseIndex != -1) {
        final course = _semesters[semIndex].courses[courseIndex];
        final updatedCourse = course.copyWith(clearanceMode: !course.clearanceMode);
        final updatedCourses = List<Course>.from(_semesters[semIndex].courses);
        updatedCourses[courseIndex] = updatedCourse;
        _semesters[semIndex] =
            _semesters[semIndex].copyWith(courses: updatedCourses);
        notifyListeners();
        await _saveData();
      }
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

    return requiredGpa.clamp(0.0, 4.0);
  }

  Future<void> clearAllData() async {
    _semesters.clear();
    notifyListeners();
    await StorageService.clearAllData();
  }
}
