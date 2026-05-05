import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/data/models/grade.dart';
import 'package:calc_bro/data/services/storage_service.dart';

class CgpaProvider extends ChangeNotifier {
  List<Semester> _semesters = [];
  bool _isLoading = true;
  bool _isFirstRun = false;

  List<Semester> get semesters => _semesters;
  bool get isLoading => _isLoading;
  bool get isFirstRun => _isFirstRun;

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

    if (_semesters.isEmpty) {
      _isFirstRun = true;
      _semesters = _getSampleData();
      await _saveData();
    }

    _isLoading = false;
    notifyListeners();
  }

  static List<Semester> _getSampleData() {
    return [
      Semester(
        name: 'Year 1 Semester 1',
        courses: [
          Course(
            title: 'Computer Fundamentals',
            code: 'CSE 1101',
            credits: 3.0,
            grade: Grade.a,
          ),
          Course(
            title: 'Computer Fundamentals Lab',
            code: 'CSE 1102',
            credits: 1.5,
            grade: Grade.aMinus,
          ),
          Course(
            title: 'Mathematics I',
            code: 'MATH 1101',
            credits: 3.0,
            grade: Grade.bPlus,
          ),
          Course(
            title: 'Physics',
            code: 'PHYS 1101',
            credits: 3.0,
            grade: Grade.b,
          ),
          Course(
            title: 'English',
            code: 'ENG 1101',
            credits: 2.0,
            grade: Grade.a,
          ),
        ],
      ),
      Semester(
        name: 'Year 1 Semester 2',
        courses: [
          Course(
            title: 'C Programming',
            code: 'CSE 1201',
            credits: 3.0,
            grade: Grade.a,
          ),
          Course(
            title: 'C Programming Lab',
            code: 'CSE 1202',
            credits: 1.5,
            grade: Grade.bPlus,
          ),
          Course(
            title: 'Mathematics II',
            code: 'MATH 1201',
            credits: 3.0,
            grade: Grade.b,
          ),
          Course(
            title: 'Electrical Circuits',
            code: 'EEE 1201',
            credits: 3.0,
            grade: Grade.bMinus,
          ),
          Course(
            title: 'Discrete Mathematics',
            code: 'CSE 1203',
            credits: 3.0,
            grade: Grade.aMinus,
          ),
        ],
      ),
    ];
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
      final updatedCourses =
          List<Course>.from(_semesters[index].courses)..add(course);
      _semesters[index] =
          _semesters[index].copyWith(courses: updatedCourses);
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
        final updatedCourses =
            List<Course>.from(_semesters[semIndex].courses);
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
      final updatedCourses =
          _semesters[semIndex].courses.where((c) => c.id != courseId).toList();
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
        final updatedCourse =
            course.copyWith(clearanceMode: !course.clearanceMode);
        final updatedCourses =
            List<Course>.from(_semesters[semIndex].courses);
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
