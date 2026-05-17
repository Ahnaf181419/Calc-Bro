import 'package:mocktail/mocktail.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/data/models/exam.dart';

class MockNotificationService extends Mock implements NotificationService {}

void registerFallbackValues() {
  registerFallbackValue(Exam(
    title: '',
    examTypeId: '',
    dateTime: DateTime(2026),
  ));
}
