import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockNotificationService extends NotificationService {
  @override
  Future<void> init() async {}
}

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final cgpaRepository = CgpaRepository(storageService: storageService);
    final examRepository = ExamRepository(storageService: storageService);
    final notificationService = MockNotificationService();

    await tester.pumpWidget(App(
      repository: cgpaRepository,
      examRepository: examRepository,
      notificationService: notificationService,
    ));
    await tester.pumpAndSettle(const Duration(milliseconds: 500));
    expect(find.text('CGPA Tracker'), findsAny);
  });
}
