import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for CGPA/semester data.
// Provides CRUD operations on semesters and their courses, with persistence.
class CgpaRepository {
  final StorageService _storageService;
  List<Semester> _semesters = [];

  CgpaRepository({required StorageService storageService})
      : _storageService = storageService;

  List<Semester> get semesters => List.unmodifiable(_semesters);

  Semester? getSemesterById(String id) {
    for (final semester in _semesters) {
      if (semester.id == id) return semester;
    }
    return null;
  }

  Future<void> loadData() async {
    _semesters = await _storageService.loadSemesters();
  }

  Future<void> addSemester(String name) async {
    final semester = Semester(name: name);
    _semesters.add(semester);
    await _saveData();
  }

  Future<void> restoreSemester(Semester semester) async {
    _semesters.add(semester);
    await _saveData();
  }

  Future<void> removeSemester(String id) async {
    _semesters.removeWhere((s) => s.id == id);
    await _saveData();
  }

  Future<void> updateSemesterName(String id, String newName) async {
    final index = _semesters.indexWhere((s) => s.id == id);
    if (index != -1) {
      _semesters[index] = _semesters[index].copyWith(name: newName);
      await _saveData();
    }
  }

  Future<void> addCourse(String semesterId, Course course) async {
    final index = _semesters.indexWhere((s) => s.id == semesterId);
    if (index != -1) {
      final updatedCourses =
          List<Course>.from(_semesters[index].courses)..add(course);
      _semesters[index] =
          _semesters[index].copyWith(courses: updatedCourses);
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
      await _saveData();
    }
  }

  // Toggles the clearance mode flag on a course.
  // Clearance mode caps the grade at 3.00 for retaken courses.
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
        await _saveData();
      }
    }
  }

  Future<void> clearAllData() async {
    _semesters.clear();
    await _storageService.clearAllData();
  }

  Future<void> clearCgpaData() async {
    _semesters.clear();
    await _storageService.clearCgpaData();
  }

  // Loads demo semester data for first-time users to explore the app.
  Future<void> loadSampleData(Map<String, double> gradingScale) async {
    _semesters = _buildSampleData(gradingScale);
    await _saveData();
  }

  Future<void> _saveData() async {
    await _storageService.saveSemesters(_semesters);
  }

  // Creates two sample semesters with typical first-year engineering courses.
  // Grade labels adapt to the current grading scale to ensure compatibility.
  List<Semester> _buildSampleData(Map<String, double> gradingScale) {
    final hasLabel = (String label) => gradingScale.containsKey(label);

    return [
      Semester(
        name: 'Year 1 Semester 1',
        courses: [
          Course(
            title: 'Computer Fundamentals',
            code: 'CSE 1101',
            credits: 3.0,
            gradeLabel: hasLabel('A') ? 'A' : gradingScale.keys.first,
          ),
          Course(
            title: 'Computer Fundamentals Lab',
            code: 'CSE 1102',
            credits: 1.5,
            gradeLabel: hasLabel('A-') ? 'A-' : gradingScale.keys.first,
          ),
          Course(
            title: 'Mathematics I',
            code: 'MATH 1101',
            credits: 3.0,
            gradeLabel: hasLabel('B+') ? 'B+' : gradingScale.keys.elementAt(1),
          ),
          Course(
            title: 'Physics',
            code: 'PHYS 1101',
            credits: 3.0,
            gradeLabel: hasLabel('B') ? 'B' : gradingScale.keys.elementAt(2),
          ),
          Course(
            title: 'English',
            code: 'ENG 1101',
            credits: 2.0,
            gradeLabel: hasLabel('A') ? 'A' : gradingScale.keys.first,
          ),
        ],
      ),
      Semester(
        name: 'Year 1 Semester 2',
        courses: [
          Course(
            title: 'Programming I',
            code: 'CSE 1201',
            credits: 3.0,
            gradeLabel: hasLabel('A') ? 'A' : gradingScale.keys.first,
          ),
          Course(
            title: 'Programming I Lab',
            code: 'CSE 1202',
            credits: 1.5,
            gradeLabel: hasLabel('B+') ? 'B+' : gradingScale.keys.elementAt(1),
          ),
          Course(
            title: 'Mathematics II',
            code: 'MATH 1201',
            credits: 3.0,
            gradeLabel: hasLabel('B') ? 'B' : gradingScale.keys.elementAt(2),
          ),
          Course(
            title: 'Electrical Circuits',
            code: 'EEE 1201',
            credits: 3.0,
            gradeLabel: hasLabel('B-') ? 'B-' : gradingScale.keys.elementAt(3),
          ),
          Course(
            title: 'Discrete Mathematics',
            code: 'CSE 1203',
            credits: 3.0,
            gradeLabel: hasLabel('A-') ? 'A-' : gradingScale.keys.first,
          ),
        ],
      ),
    ];
  }
}
