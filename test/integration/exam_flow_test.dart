import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/data/models/exam.dart';

class MockNotificationService extends NotificationService {
  @override
  Future<void> init() async {}

  @override
  Future<void> scheduleExamNotifications(Exam exam) async {}

  @override
  Future<void> cancelExamNotifications(String examId) async {}
}

void main() {
  test('add exam via provider updates exam list', () async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final examRepository = ExamRepository(storageService: storageService);
    await examRepository.loadData();
    await examRepository.loadDefaultExamTypes();
    final notificationService = MockNotificationService();

    final provider = ExamProvider(
      repository: examRepository,
      notificationService: notificationService,
    );
    await Future.delayed(const Duration(milliseconds: 50));

    await provider.addExam(Exam(
      title: 'CSE 3101 Midterm',
      examTypeId: examRepository.examTypes.first.id,
      dateTime: DateTime.now().add(const Duration(days: 7)),
      venue: 'Room 601',
    ));

    expect(provider.exams.length, 1);
    expect(provider.exams.first.title, 'CSE 3101 Midterm');
    expect(provider.upcomingExams.length, 1);
    expect(provider.nextExam, isNotNull);
  });

  test('exam provider loads default types and manages topics', () async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final examRepository = ExamRepository(storageService: storageService);
    await examRepository.loadData();
    await examRepository.loadDefaultExamTypes();
    final notificationService = MockNotificationService();

    final provider = ExamProvider(
      repository: examRepository,
      notificationService: notificationService,
    );
    await Future.delayed(const Duration(milliseconds: 50));

    expect(provider.examTypes.length, 6);

    await provider.addExam(Exam(
      title: 'PHY Final',
      examTypeId: provider.examTypes[1].id,
      dateTime: DateTime.now().add(const Duration(days: 3)),
    ));

    final exam = provider.exams.first;
    expect(exam.title, 'PHY Final');

    await provider.toggleTopicStudied(exam.id, 'nonexistent');
    await provider.toggleTopicPriority(exam.id, 'nonexistent');

    expect(provider.daysUntilNextExam, 3);
  });
}
