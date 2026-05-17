import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';
import '../helpers/mock_notification_service.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  late ExamProvider provider;
  late ExamRepository repository;
  late MockNotificationService notificationService;

  setUpAll(() {
    registerFallbackValues();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    repository = ExamRepository(storageService: storageService);
    await repository.loadData();
    await repository.loadDefaultExamTypes();
    notificationService = MockNotificationService();
    when(() => notificationService.init()).thenAnswer((_) async {});
    when(() => notificationService.scheduleExamNotifications(any())).thenAnswer((_) async {});
    when(() => notificationService.cancelExamNotifications(any())).thenAnswer((_) async {});
    when(() => notificationService.cancelAllNotifications()).thenAnswer((_) async {});
    when(() => notificationService.requestPermissions()).thenAnswer((_) async => true);
    provider = ExamProvider(
      repository: repository,
      notificationService: notificationService,
    );
    await provider.initialized;
  });

  test('initial state starts loading then completes', () async {
    SharedPreferences.setMockInitialValues({});
    final newStorage = StorageService();
    await newStorage.init();
    final newRepo = ExamRepository(storageService: newStorage);
    final newProvider = ExamProvider(
      repository: newRepo,
      notificationService: notificationService,
    );
    expect(newProvider.isLoading, isTrue);
    await newProvider.initialized;
    expect(newProvider.isLoading, isFalse);
    expect(newProvider.examTypes.length, 6);
  });

  test('loads default exam types', () {
    expect(provider.examTypes.length, 6);
    expect(provider.examTypes.first.name, 'Midterm');
  });

  test('addExam adds exam and schedules notification', () async {
    final exam = Exam(
      title: 'CSE Midterm',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 7)),
    );

    await provider.addExam(exam);
    expect(provider.exams.length, 1);
    expect(provider.exams.first.title, 'CSE Midterm');
    verify(() => notificationService.scheduleExamNotifications(any())).called(1);
  });

  test('updateExam cancels old notification and schedules new', () async {
    final exam = Exam(
      title: 'CSE Midterm',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 7)),
    );
    await provider.addExam(exam);

    final updated = exam.copyWith(title: 'CSE Final');
    await provider.updateExam(updated);

    expect(provider.exams.first.title, 'CSE Final');
    verify(() => notificationService.cancelExamNotifications(any())).called(1);
  });

  test('deleteExam cancels notification and removes exam', () async {
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
    );
    await provider.addExam(exam);

    await provider.deleteExam(exam.id);
    expect(provider.exams.length, 0);
    verify(() => notificationService.cancelExamNotifications(any())).called(1);
  });

  test('markExamCompleted cancels notification', () async {
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
    );
    await provider.addExam(exam);

    await provider.markExamCompleted(exam.id);
    expect(provider.exams.first.isCompleted, true);
    verify(() => notificationService.cancelExamNotifications(any())).called(1);
  });

  test('upcomingExams returns sorted future exams', () async {
    final exam1 = Exam(
      title: 'Exam A',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 10)),
    );
    final exam2 = Exam(
      title: 'Exam B',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 3)),
    );
    await provider.addExam(exam1);
    await provider.addExam(exam2);

    final upcoming = provider.upcomingExams;
    expect(upcoming.length, 2);
    expect(upcoming.first.title, 'Exam B');
  });

  test('nextExam returns closest upcoming exam', () async {
    final exam = Exam(
      title: 'Closest',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 2)),
    );
    await provider.addExam(exam);

    expect(provider.nextExam, isNotNull);
    expect(provider.nextExam!.title, 'Closest');
  });

  test('daysUntilNextExam returns correct days', () async {
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
    );
    await provider.addExam(exam);

    expect(provider.daysUntilNextExam, 5);
  });

  test('toggleTopicStudied flips studied state', () async {
    final topic = SyllabusTopic(title: 'Chapter 1');
    final syllabus = SyllabusContent(topics: [topic]);
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
      syllabus: syllabus,
    );
    await provider.addExam(exam);

    await provider.toggleTopicStudied(exam.id, topic.id);
    expect(provider.exams.first.syllabus.topics.first.isStudied, true);

    await provider.toggleTopicStudied(exam.id, topic.id);
    expect(provider.exams.first.syllabus.topics.first.isStudied, false);
  });

  test('toggleTopicPriority flips priority state', () async {
    final topic = SyllabusTopic(title: 'Chapter 1');
    final syllabus = SyllabusContent(topics: [topic]);
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
      syllabus: syllabus,
    );
    await provider.addExam(exam);

    await provider.toggleTopicPriority(exam.id, topic.id);
    expect(provider.exams.first.syllabus.topics.first.isPriority, true);
  });

  test('addTopic adds topic to exam', () async {
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
    );
    await provider.addExam(exam);

    final topic = SyllabusTopic(title: 'New Topic');
    await provider.addTopic(exam.id, topic);

    expect(provider.exams.first.syllabus.topics.length, 1);
    expect(provider.exams.first.syllabus.topics.first.title, 'New Topic');
  });

  test('removeTopic removes topic from exam', () async {
    final topic = SyllabusTopic(title: 'Chapter 1');
    final syllabus = SyllabusContent(topics: [topic]);
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
      syllabus: syllabus,
    );
    await provider.addExam(exam);

    await provider.removeTopic(exam.id, topic.id);
    expect(provider.exams.first.syllabus.topics.length, 0);
  });

  test('addExamType adds custom type', () async {
    final type = ExamType(name: 'Viva', colorValue: 0xFF123456);
    await provider.addExamType(type);
    expect(provider.examTypes.length, 7);
    expect(provider.examTypes.last.name, 'Viva');
  });

  test('deleteExamType removes custom type', () async {
    final type = ExamType(name: 'Viva', colorValue: 0xFF123456);
    await provider.addExamType(type);

    await provider.deleteExamType(type.id);
    expect(provider.examTypes.length, 6);
  });

  test('getExamTypeById returns correct type', () {
    final type = provider.getExamTypeById(provider.examTypes.first.id);
    expect(type, isNotNull);
    expect(type!.name, 'Midterm');
  });

  test('overallStudyProgress returns 0 for no exams with topics', () {
    expect(provider.overallStudyProgress, 0.0);
  });

  test('overallStudyProgress calculates average across exams', () async {
    final topic1 = SyllabusTopic(title: 'A', isStudied: true);
    final topic2 = SyllabusTopic(title: 'B', isStudied: false);
    final exam = Exam(
      title: 'Test',
      examTypeId: provider.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 5)),
      syllabus: SyllabusContent(topics: [topic1, topic2]),
    );
    await provider.addExam(exam);

    expect(provider.overallStudyProgress, 50.0);
  });
}
