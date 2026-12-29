import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/repositories/schedule_repository.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/presentation/providers/schedule_provider.dart';
import 'package:calc_bro/presentation/widgets/dashboard/campus_plan_card.dart';

void main() {
  testWidgets('shows a real next class and allows timing adjustments', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService();
    await storage.init();
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    await storage.saveScheduleEntries([
      ScheduleEntry(
        title: 'Algorithms',
        dayOfWeek: tomorrow.weekday,
        startMinutes: 540,
        endMinutes: 600,
        type: ScheduleEntryType.class_,
      ),
    ]);
    final schedule = ScheduleProvider(
      repository: ScheduleRepository(storageService: storage),
    );
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: schedule,
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: CampusPlanCard())),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Algorithms'), findsOneWidget);
    expect(find.text('Suggested times only. No alarm is set.'), findsOneWidget);

    await tester.tap(find.text('Adjust timing'));
    await tester.pumpAndSettle();
    expect(find.text('Morning timing'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Morning timing'), findsNothing);
    expect(await storage.hasKey(StorageService.campusPlanKey), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    schedule.dispose();
  });
}
