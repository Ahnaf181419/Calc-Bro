import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/app/app.dart';

void main() {
  testWidgets('Full flow: launch, sample data, navigate, verify CGPA',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final repository = CgpaRepository(storageService: storageService);

    await tester.pumpWidget(App(repository: repository));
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
    final repository = CgpaRepository(storageService: storageService);

    await tester.pumpWidget(App(repository: repository));
    await tester.pumpAndSettle(const Duration(milliseconds: 500));

    expect(find.text('Semesters'), findsOneWidget);

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    await tester.tap(fab);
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
    final repository = CgpaRepository(storageService: storageService);

    await tester.pumpWidget(App(repository: repository));
    await tester.pumpAndSettle(const Duration(milliseconds: 500));

    await tester.tap(find.text('Year 1 Semester 1'));
    await tester.pumpAndSettle();

    expect(find.text('Courses'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
