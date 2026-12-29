import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/repositories/flashcard_repository.dart';
import 'package:calc_bro/data/repositories/study_repository.dart';
import 'package:calc_bro/data/repositories/note_repository.dart';
import 'package:calc_bro/data/repositories/schedule_repository.dart';
import 'package:calc_bro/data/repositories/task_repository.dart';
import 'package:calc_bro/app/app.dart';
import '../helpers/mock_notification_service.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  setUpAll(() {
    registerFallbackValues();
  });

  Future<void> launchApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final cgpaRepository = CgpaRepository(storageService: storageService);
    final examRepository = ExamRepository(storageService: storageService);
    final flashcardRepository = FlashcardRepository(storageService: storageService);
    final studyRepository = StudyRepository(storageService: storageService);
    final noteRepository = NoteRepository(storageService: storageService);
    final scheduleRepository = ScheduleRepository(storageService: storageService);
    final taskRepository = TaskRepository(storageService: storageService);
    final notificationService = MockNotificationService();
    when(() => notificationService.init()).thenAnswer((_) async {});
    when(() => notificationService.scheduleExamNotifications(any())).thenAnswer((_) async {});
    when(() => notificationService.cancelExamNotifications(any())).thenAnswer((_) async {});

    await tester.pumpWidget(App(
      repository: cgpaRepository,
      examRepository: examRepository,
      taskRepository: taskRepository,
      flashcardRepository: flashcardRepository,
      studyRepository: studyRepository,
      noteRepository: noteRepository,
      scheduleRepository: scheduleRepository,
      notificationService: notificationService,
      storageService: storageService,
    ));
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
  }

  testWidgets('Full flow: launch and verify dashboard',
      (tester) async {
    await launchApp(tester);

    expect(find.text('StudyBro'), findsAny);
    expect(find.text('Semesters'), findsOneWidget);
  });

  testWidgets('Full flow: add semester dialog opens and validates',
      (tester) async {
    await launchApp(tester);

    expect(find.text('Semesters'), findsOneWidget);

    final addButton = find.byIcon(Icons.add);
    expect(addButton, findsWidgets);
    await tester.tap(addButton.first);
    await tester.pumpAndSettle();

    expect(find.text('Add Semester'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    final elevatedButtons = find.byType(ElevatedButton);
    expect(elevatedButtons, findsWidgets);

    await tester.enterText(find.byType(TextField), 'Year 3 Semester 1');
    await tester.tap(elevatedButtons.last);
    await tester.pumpAndSettle();

    expect(find.text('Add Semester'), findsNothing);
  });

  testWidgets('Full flow: add semester then tap to navigate to detail',
      (tester) async {
    await launchApp(tester);

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Sem 1');
    await tester.tap(find.byType(ElevatedButton).last);
    await tester.pumpAndSettle();

    final semesterFinder = find.text('Sem 1');
    // The Semesters section renders at the bottom of a lazily built
    // ListView, and the CgpaCard appears only once a semester exists —
    // so the card is not instantiated until we scroll it into view.
    await tester.scrollUntilVisible(
      semesterFinder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(semesterFinder, findsOneWidget);
    await tester.tap(semesterFinder, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.text('Courses'), findsOneWidget);
  });
}
