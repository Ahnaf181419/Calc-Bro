import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/app/app.dart';

class MockNotificationService extends NotificationService {
  @override
  Future<void> init() async {}
}

void main() {
  testWidgets('Full flow: launch, sample data, navigate, verify CGPA',
      (tester) async {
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
    expect(find.text('Cumulative GPA'), findsOneWidget);

    expect(find.textContaining('sem'), findsWidgets);
    expect(find.text('Semesters'), findsOneWidget);
  });

  testWidgets('Full flow: add semester dialog opens and validates',
      (tester) async {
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

    expect(find.text('Semesters'), findsOneWidget);

    final addButton = find.text('Add');
    expect(addButton, findsOneWidget);
    await tester.tap(addButton);
    await tester.pumpAndSettle();

    expect(find.text('Add Semester'), findsOneWidget);
    expect(find.byType(TextFormField), findsOneWidget);

    final elevatedButtons = find.byType(ElevatedButton);
    expect(elevatedButtons, findsWidgets);

    await tester.enterText(find.byType(TextFormField), 'Year 3 Semester 1');
    await tester.tap(elevatedButtons.last);
    await tester.pumpAndSettle();

    expect(find.text('Add Semester'), findsNothing);
  });

  testWidgets('Full flow: tap semester navigates to detail',
      (tester) async {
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

    final semesterFinder = find.text('Year 1 Semester 1');
    await tester.ensureVisible(semesterFinder);
    await tester.pumpAndSettle();
    await tester.tap(semesterFinder, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.text('Courses'), findsOneWidget);
  });
}
