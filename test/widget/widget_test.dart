import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../helpers/mock_notification_service.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  setUpAll(() {
    registerFallbackValues();
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final cgpaRepository = CgpaRepository(storageService: storageService);
    final examRepository = ExamRepository(storageService: storageService);
    final notificationService = MockNotificationService();
    when(() => notificationService.init()).thenAnswer((_) async {});
    when(() => notificationService.scheduleExamNotifications(any())).thenAnswer((_) async {});
    when(() => notificationService.cancelExamNotifications(any())).thenAnswer((_) async {});

    await tester.pumpWidget(App(
      repository: cgpaRepository,
      examRepository: examRepository,
      notificationService: notificationService,
      storageService: storageService,
    ));
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
    expect(find.text('StudyBro'), findsAny);
  });
}
