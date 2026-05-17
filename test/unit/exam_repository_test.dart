import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';

void main() {
  late ExamRepository repository;
  late StorageService storageService;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storageService = StorageService();
    await storageService.init();
    repository = ExamRepository(storageService: storageService);
    await repository.loadData();
    await repository.loadDefaultExamTypes();
  });

  group('ExamRepository default exam types', () {
    test('loads 6 default exam types', () {
      expect(repository.examTypes.length, 6);
      expect(repository.examTypes[0].name, 'Midterm');
      expect(repository.examTypes[1].name, 'Final');
      expect(repository.examTypes[2].name, 'Quiz');
    });

    test('default types are marked as default', () {
      for (final type in repository.examTypes) {
        expect(type.isDefault, true);
      }
    });
  });

  group('ExamRepository exam CRUD', () {
    test('addExam adds exam to list', () async {
      final exam = Exam(
        title: 'CSE 3101 Midterm',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 7)),
        venue: 'Room 601',
      );

      await repository.addExam(exam);
      expect(repository.exams.length, 1);
      expect(repository.exams.first.title, 'CSE 3101 Midterm');
    });

    test('getExamById returns correct exam', () async {
      final exam = Exam(
        title: 'MATH Quiz',
        examTypeId: repository.examTypes[2].id,
        dateTime: DateTime.now().add(const Duration(days: 3)),
      );
      await repository.addExam(exam);

      final found = repository.getExamById(exam.id);
      expect(found, isNotNull);
      expect(found!.title, 'MATH Quiz');
    });

    test('getExamById returns null for unknown id', () {
      expect(repository.getExamById('nonexistent'), isNull);
    });

    test('updateExam updates existing exam', () async {
      final exam = Exam(
        title: 'CSE Midterm',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 7)),
      );
      await repository.addExam(exam);

      final updated = exam.copyWith(title: 'CSE Final');
      await repository.updateExam(updated);

      expect(repository.exams.first.title, 'CSE Final');
    });

    test('deleteExam removes exam', () async {
      final exam = Exam(
        title: 'Test Exam',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
      );
      await repository.addExam(exam);
      expect(repository.exams.length, 1);

      await repository.deleteExam(exam.id);
      expect(repository.exams.length, 0);
    });

    test('markExamCompleted marks exam as completed', () async {
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
      );
      await repository.addExam(exam);

      await repository.markExamCompleted(exam.id);
      expect(repository.exams.first.isCompleted, true);
    });
  });

  group('ExamRepository filtering', () {
    late Exam exam1;
    late Exam exam2;
    late Exam exam3;

    setUp(() async {
      exam1 = Exam(
        title: 'CSE Midterm',
        examTypeId: repository.examTypes[0].id,
        dateTime: DateTime.now().add(const Duration(days: 3)),
        semesterTag: 'Year 3 Sem 1',
      );
      exam2 = Exam(
        title: 'MATH Quiz',
        examTypeId: repository.examTypes[2].id,
        dateTime: DateTime.now().add(const Duration(days: 7)),
        semesterTag: 'Year 3 Sem 1',
      );
      exam3 = Exam(
        title: 'PHY Final',
        examTypeId: repository.examTypes[1].id,
        dateTime: DateTime.now().subtract(const Duration(days: 2)),
        semesterTag: 'Year 2 Sem 2',
      );

      await repository.addExam(exam1);
      await repository.addExam(exam2);
      await repository.addExam(exam3);
    });

    test('getUpcomingExams returns only future exams sorted by date', () {
      final upcoming = repository.getUpcomingExams();
      expect(upcoming.length, 2);
      expect(upcoming.first.title, 'CSE Midterm');
      expect(upcoming.last.title, 'MATH Quiz');
    });

    test('getPastExams returns past exams', () {
      final past = repository.getPastExams();
      expect(past.length, 1);
      expect(past.first.title, 'PHY Final');
    });

    test('getExamsBySemester filters by semester tag', () {
      final filtered = repository.getExamsBySemester('Year 3 Sem 1');
      expect(filtered.length, 2);
    });

    test('getExamsByType filters by exam type', () {
      final filtered = repository.getExamsByType(repository.examTypes[0].id);
      expect(filtered.length, 1);
      expect(filtered.first.title, 'CSE Midterm');
    });

    test('getNextExam returns closest upcoming exam', () {
      final next = repository.getNextExam();
      expect(next, isNotNull);
      expect(next!.title, 'CSE Midterm');
    });

    test('getDaysUntilExam returns correct days', () {
      final days = repository.getDaysUntilExam(exam1);
      expect(days, 3);
    });

    test('getGapDays returns correct gap', () {
      final gap = repository.getGapDays(exam1, exam2);
      expect(gap, 4);
    });

    test('getExamsForDate returns exams on specific date', () {
      final targetDate = DateTime.now().add(const Duration(days: 3));
      final exams = repository.getExamsForDate(targetDate);
      expect(exams.length, 1);
      expect(exams.first.title, 'CSE Midterm');
    });

    test('getTimeUntilNextExam returns duration to next exam', () {
      final duration = repository.getTimeUntilNextExam();
      expect(duration, isNotNull);
      expect(duration!.inDays, greaterThanOrEqualTo(2));
      expect(duration.inDays, lessThanOrEqualTo(4));
    });

    test('getExamsForWeek returns exams within week range', () {
      final weekStart = DateTime.now().add(const Duration(days: 2));
      final weekExams = repository.getExamsForWeek(weekStart);
      expect(weekExams.length, 2);
    });

    test('getExamsForWeek excludes exams outside week', () {
      final weekStart = DateTime.now().add(const Duration(days: 5));
      final weekExams = repository.getExamsForWeek(weekStart);
      expect(weekExams.length, 1);
      expect(weekExams.first.title, 'MATH Quiz');
    });
  });

  group('ExamRepository syllabus management', () {
    test('addSyllabusTopic adds topic to exam syllabus', () async {
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
      );
      await repository.addExam(exam);

      final topic = SyllabusTopic(title: 'Chapter 1');
      await repository.addSyllabusTopic(exam.id, topic);

      final updated = repository.getExamById(exam.id);
      expect(updated!.syllabus.topics.length, 1);
      expect(updated.syllabus.topics.first.title, 'Chapter 1');
    });

    test('updateSyllabusTopic toggles studied', () async {
      final topic = SyllabusTopic(title: 'Chapter 1');
      final syllabus = SyllabusContent(topics: [topic]);
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
        syllabus: syllabus,
      );
      await repository.addExam(exam);

      await repository.updateSyllabusTopic(
        examId: exam.id,
        topicId: topic.id,
        isStudied: true,
      );

      final updated = repository.getExamById(exam.id);
      expect(updated!.syllabus.topics.first.isStudied, true);
    });

    test('updateSyllabusTopic toggles priority', () async {
      final topic = SyllabusTopic(title: 'Chapter 1');
      final syllabus = SyllabusContent(topics: [topic]);
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
        syllabus: syllabus,
      );
      await repository.addExam(exam);

      await repository.updateSyllabusTopic(
        examId: exam.id,
        topicId: topic.id,
        isPriority: true,
      );

      final updated = repository.getExamById(exam.id);
      expect(updated!.syllabus.topics.first.isPriority, true);
    });

    test('removeSyllabusTopic removes topic', () async {
      final topic = SyllabusTopic(title: 'Chapter 1');
      final syllabus = SyllabusContent(topics: [topic]);
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
        syllabus: syllabus,
      );
      await repository.addExam(exam);

      await repository.removeSyllabusTopic(exam.id, topic.id);

      final updated = repository.getExamById(exam.id);
      expect(updated!.syllabus.topics.length, 0);
    });

    test('updateSyllabusRawText updates raw text', () async {
      final exam = Exam(
        title: 'Test',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
      );
      await repository.addExam(exam);

      await repository.updateSyllabusRawText(exam.id, 'Chapter 1-5');

      final updated = repository.getExamById(exam.id);
      expect(updated!.syllabus.rawText, 'Chapter 1-5');
    });
  });

  group('ExamRepository exam type CRUD', () {
    test('addExamType adds custom type', () async {
      final type = ExamType(name: 'Viva', colorValue: 0xFF123456);
      await repository.addExamType(type);
      expect(repository.examTypes.length, 7);
      expect(repository.examTypes.last.name, 'Viva');
    });

    test('deleteExamType removes custom type', () async {
      final type = ExamType(name: 'Viva', colorValue: 0xFF123456);
      await repository.addExamType(type);
      expect(repository.examTypes.length, 7);

      await repository.deleteExamType(type.id);
      expect(repository.examTypes.length, 6);
    });
  });

  group('ExamRepository persistence', () {
    test('exams persist after reload', () async {
      final exam = Exam(
        title: 'Persistent Exam',
        examTypeId: repository.examTypes.first.id,
        dateTime: DateTime.now().add(const Duration(days: 5)),
      );
      await repository.addExam(exam);

      final newRepo = ExamRepository(storageService: storageService);
      await newRepo.loadData();
      await newRepo.loadDefaultExamTypes();

      expect(newRepo.exams.length, 1);
      expect(newRepo.exams.first.title, 'Persistent Exam');
    });
  });

  group('SyllabusContent progress', () {
    test('progressPercentage calculates correctly', () {
      final topics = [
        SyllabusTopic(title: 'A', isStudied: true),
        SyllabusTopic(title: 'B', isStudied: false),
        SyllabusTopic(title: 'C', isStudied: true),
        SyllabusTopic(title: 'D', isStudied: false),
      ];
      final syllabus = SyllabusContent(topics: topics);

      expect(syllabus.progressPercentage, 50.0);
      expect(syllabus.studiedTopics, 2);
      expect(syllabus.remainingTopics, 2);
      expect(syllabus.totalTopics, 4);
    });

    test('empty topics returns 0 progress', () {
      final syllabus = SyllabusContent(topics: []);
      expect(syllabus.progressPercentage, 0.0);
      expect(syllabus.totalTopics, 0);
    });
  });
}
