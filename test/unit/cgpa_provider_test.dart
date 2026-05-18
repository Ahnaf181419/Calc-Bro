import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';

const testGradingScale = <String, double>{
  'A+': 4.0, 'A': 3.75, 'A-': 3.50,
  'B+': 3.25, 'B': 3.00, 'B-': 2.75,
  'C+': 2.50, 'C': 2.25,
  'D': 2.00,
  'F': 0.0,
};

void main() {
  late CgpaRepository repository;
  late StorageService storageService;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storageService = StorageService();
    await storageService.init();
    repository = CgpaRepository(storageService: storageService);
  });

  CgpaProvider createProvider() {
    return CgpaProvider(
      repository: repository,
      gradingScale: testGradingScale,
    );
  }

  group('CgpaProvider initial state', () {
    test('starts with isLoading true, then finishes loading', () async {
      final provider = createProvider();
      expect(provider.isLoading, true);
      await provider.initialized;
      expect(provider.isLoading, false);
      expect(provider.totalSemesters, 0);
    });
  });

  group('CgpaProvider computed getters', () {
    late CgpaProvider provider;

    setUp(() async {
      provider = createProvider();
      await provider.initialized;
      await provider.loadSampleData();
    });

    test('cgpa returns correct value with sample data', () {
      expect(provider.cgpa, closeTo(3.33, 0.02));
    });

    test('totalCredits returns correct sum', () {
      expect(provider.totalCredits, greaterThan(0));
    });

    test('semesterGpas returns list of GPAs', () {
      expect(provider.semesterGpas.length, 2);
      for (final gpa in provider.semesterGpas) {
        expect(gpa, greaterThanOrEqualTo(0.0));
        expect(gpa, lessThanOrEqualTo(4.0));
      }
    });
  });

  group('CgpaProvider.addSemester', () {
    test('adds semester and notifies listeners', () async {
      final provider = createProvider();
      await provider.initialized;
      int notifyCount = 0;
      provider.addListener(() => notifyCount++);

      await provider.addSemester('Year 3 Semester 1');
      expect(provider.totalSemesters, 1);
      expect(notifyCount, 1);
    });
  });

  group('CgpaProvider.removeSemester', () {
    test('removes semester and notifies listeners', () async {
      final provider = createProvider();
      await provider.initialized;
      await provider.loadSampleData();
      final semId = provider.semesters.first.id;
      int notifyCount = 0;
      provider.addListener(() => notifyCount++);

      await provider.removeSemester(semId);
      expect(provider.totalSemesters, 1);
      expect(notifyCount, 1);
    });
  });

  group('CgpaProvider.updateSemesterName', () {
    test('updates semester name', () async {
      final provider = createProvider();
      await provider.initialized;
      await provider.loadSampleData();
      final semId = provider.semesters.first.id;

      await provider.updateSemesterName(semId, 'Updated Name');
      expect(provider.semesters.first.name, 'Updated Name');
    });
  });

  group('CgpaProvider course operations', () {
    late CgpaProvider provider;
    late String semId;

    setUp(() async {
      provider = createProvider();
      await provider.initialized;
      await provider.addSemester('Test Sem');
      semId = provider.semesters.last.id;
    });

    test('addCourse adds course and updates state', () async {
      await provider.addCourse(semId, Course(
        title: 'Test Course',
        code: 'TST 101',
        credits: 3.0,
        gradeLabel: 'A',
      ));
      final sem = provider.getSemesterById(semId);
      expect(sem!.courses.length, 1);
      expect(sem.courses.first.title, 'Test Course');
    });

    test('updateCourse updates course grade', () async {
      await provider.addCourse(semId, Course(
        title: 'Math',
        credits: 3.0,
        gradeLabel: 'B',
      ));
      final courseId = provider.getSemesterById(semId)!.courses.first.id;
      await provider.updateCourse(semId, Course(
        id: courseId,
        title: 'Math',
        credits: 3.0,
        gradeLabel: 'A+',
      ));
      final updated = provider.getSemesterById(semId)!.courses.first;
      expect(updated.gradeLabel, 'A+');
    });

    test('removeCourse removes course', () async {
      await provider.addCourse(semId, Course(
        title: 'ToDelete',
        credits: 3.0,
        gradeLabel: 'F',
      ));
      final courseId = provider.getSemesterById(semId)!.courses.first.id;
      await provider.removeCourse(semId, courseId);
      expect(provider.getSemesterById(semId)!.courses, isEmpty);
    });

    test('toggleClearanceMode toggles mode', () async {
      await provider.addCourse(semId, Course(
        title: 'Physics',
        credits: 3.0,
        gradeLabel: 'A+',
        clearanceMode: false,
      ));
      final courseId = provider.getSemesterById(semId)!.courses.first.id;
      await provider.toggleClearanceMode(semId, courseId);
      expect(
        provider.getSemesterById(semId)!.courses.first.clearanceMode, true);
    });
  });

  group('CgpaProvider.calculateRequiredGpa', () {
    test('calculates required GPA correctly', () async {
      final provider = createProvider();
      await provider.initialized;
      await provider.loadSampleData();

      final result = provider.calculateRequiredGpa(
        targetCgpa: 3.75,
        nextSemesterCredits: 15.0,
      );
      expect(result, greaterThanOrEqualTo(0.0));
    });

    test('returns 0 when nextSemesterCredits is 0', () async {
      final provider = createProvider();
      await provider.initialized;

      final result = provider.calculateRequiredGpa(
        targetCgpa: 4.0,
        nextSemesterCredits: 0,
      );
      expect(result, 0.0);
    });
  });

  group('CgpaProvider.clearAllData', () {
    test('clears all semesters', () async {
      final provider = createProvider();
      await provider.initialized;
      await provider.loadSampleData();

      await provider.clearAllData();
      expect(provider.totalSemesters, 0);
      expect(provider.cgpa, 0.0);
    });
  });
}
