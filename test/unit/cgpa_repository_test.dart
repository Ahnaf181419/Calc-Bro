import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/models/course.dart';

const testGradingScale = <String, double>{
  'A+': 4.0, 'A': 3.75, 'A-': 3.50,
  'B+': 3.25, 'B': 3.00, 'B-': 2.75,
  'C+': 2.50, 'C': 2.25,
  'D': 2.00,
  'F': 0.0,
};

void main() {
  late StorageService storageService;
  late CgpaRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storageService = StorageService();
    await storageService.init();
    repository = CgpaRepository(storageService: storageService);
  });

  group('CgpaRepository.loadData', () {
    test('returns empty list when no data stored', () async {
      await repository.loadData();
      expect(repository.semesters, isEmpty);
    });
  });

  group('CgpaRepository.addSemester', () {
    test('adds a semester', () async {
      await repository.addSemester('Year 1 Semester 1');
      expect(repository.semesters.length, 1);
      expect(repository.semesters.first.name, 'Year 1 Semester 1');
    });

    test('semester gets auto-generated id', () async {
      await repository.addSemester('Test');
      expect(repository.semesters.first.id, isNotEmpty);
    });

    test('persists to storage', () async {
      await repository.addSemester('Sem 1');
      final repo2 = CgpaRepository(storageService: storageService);
      await repo2.loadData();
      expect(repo2.semesters.length, 1);
      expect(repo2.semesters.first.name, 'Sem 1');
    });
  });

  group('CgpaRepository.removeSemester', () {
    test('removes a semester by id', () async {
      await repository.addSemester('Sem 1');
      await repository.addSemester('Sem 2');
      final id = repository.semesters.first.id;
      await repository.removeSemester(id);
      expect(repository.semesters.length, 1);
      expect(repository.semesters.first.name, 'Sem 2');
    });

    test('does nothing if id not found', () async {
      await repository.addSemester('Sem 1');
      await repository.removeSemester('nonexistent');
      expect(repository.semesters.length, 1);
    });
  });

  group('CgpaRepository.updateSemesterName', () {
    test('updates semester name', () async {
      await repository.addSemester('Old Name');
      final id = repository.semesters.first.id;
      await repository.updateSemesterName(id, 'New Name');
      expect(repository.semesters.first.name, 'New Name');
    });

    test('does nothing if id not found', () async {
      await repository.addSemester('Sem 1');
      await repository.updateSemesterName('nonexistent', 'New');
      expect(repository.semesters.first.name, 'Sem 1');
    });
  });

  group('CgpaRepository.addCourse', () {
    test('adds course to semester', () async {
      await repository.addSemester('Sem 1');
      final semId = repository.semesters.first.id;
      final course = Course(
        title: 'Data Structures',
        code: 'CSE 2101',
        credits: 3.0,
        gradeLabel: 'A',
      );
      await repository.addCourse(semId, course);
      final semester = repository.getSemesterById(semId);
      expect(semester!.courses.length, 1);
      expect(semester.courses.first.title, 'Data Structures');
    });

    test('does nothing if semester not found', () async {
      final course = Course(
        title: 'Test',
        credits: 3.0,
        gradeLabel: 'A',
      );
      await repository.addCourse('nonexistent', course);
      expect(repository.semesters, isEmpty);
    });
  });

  group('CgpaRepository.updateCourse', () {
    test('updates existing course', () async {
      await repository.addSemester('Sem 1');
      final semId = repository.semesters.first.id;
      final course = Course(
        title: 'Math',
        code: 'MATH 1101',
        credits: 3.0,
        gradeLabel: 'B',
      );
      await repository.addCourse(semId, course);
      final courseId = repository.semesters.first.courses.first.id;
      final updated = Course(
        id: courseId,
        title: 'Math',
        code: 'MATH 1101',
        credits: 3.0,
        gradeLabel: 'A+',
      );
      await repository.updateCourse(semId, updated);
      expect(repository.semesters.first.courses.first.gradeLabel, 'A+');
    });

    test('does nothing if semester not found', () async {
      await repository.updateCourse('nonexistent', Course(
        title: 'T',
        credits: 3.0,
        gradeLabel: 'A',
      ));
    });
  });

  group('CgpaRepository.removeCourse', () {
    test('removes course from semester', () async {
      await repository.addSemester('Sem 1');
      final semId = repository.semesters.first.id;
      await repository.addCourse(semId, Course(
        title: 'Course 1',
        credits: 3.0,
        gradeLabel: 'A',
      ));
      await repository.addCourse(semId, Course(
        title: 'Course 2',
        credits: 3.0,
        gradeLabel: 'B',
      ));
      final courseId = repository.semesters.first.courses.first.id;
      await repository.removeCourse(semId, courseId);
      expect(repository.semesters.first.courses.length, 1);
      expect(repository.semesters.first.courses.first.title, 'Course 2');
    });
  });

  group('CgpaRepository.toggleClearanceMode', () {
    test('toggles clearance mode on course', () async {
      await repository.addSemester('Sem 1');
      final semId = repository.semesters.first.id;
      await repository.addCourse(semId, Course(
        title: 'Physics',
        credits: 3.0,
        gradeLabel: 'A+',
        clearanceMode: false,
      ));
      final courseId = repository.semesters.first.courses.first.id;
      await repository.toggleClearanceMode(semId, courseId);
      expect(repository.semesters.first.courses.first.clearanceMode, true);
      await repository.toggleClearanceMode(semId, courseId);
      expect(repository.semesters.first.courses.first.clearanceMode, false);
    });
  });

  group('CgpaRepository.clearAllData', () {
    test('clears all semesters', () async {
      await repository.addSemester('Sem 1');
      await repository.addSemester('Sem 2');
      await repository.clearAllData();
      expect(repository.semesters, isEmpty);
    });
  });

  group('CgpaRepository.loadSampleData', () {
    test('loads 2 sample semesters', () async {
      await repository.loadSampleData(testGradingScale);
      expect(repository.semesters.length, 2);
    });

    test('first semester has 5 courses', () async {
      await repository.loadSampleData(testGradingScale);
      expect(repository.semesters.first.courses.length, 5);
    });

    test('second semester has 5 courses', () async {
      await repository.loadSampleData(testGradingScale);
      expect(repository.semesters[1].courses.length, 5);
    });

    test('sample data yields expected CGPA', () async {
      await repository.loadSampleData(testGradingScale);
      double totalCredits = 0;
      double totalQp = 0;
      for (final sem in repository.semesters) {
        totalCredits += sem.totalCredits(testGradingScale);
        totalQp += sem.totalQualityPoints(testGradingScale);
      }
      final cgpa = totalQp / totalCredits;
      expect(cgpa, closeTo(3.33, 0.02));
    });
  });

  group('CgpaRepository.semesters immutability', () {
    test('returned list is unmodifiable', () async {
      await repository.addSemester('Sem 1');
      expect(() => repository.semesters.add(repository.semesters.first),
          throwsUnsupportedError);
    });
  });

  group('CgpaRepository.getSemesterById', () {
    test('returns semester when found', () async {
      await repository.addSemester('Sem 1');
      final id = repository.semesters.first.id;
      expect(repository.getSemesterById(id), isNotNull);
      expect(repository.getSemesterById(id)!.name, 'Sem 1');
    });

    test('returns null when not found', () async {
      expect(repository.getSemesterById('nonexistent'), isNull);
    });
  });
}
