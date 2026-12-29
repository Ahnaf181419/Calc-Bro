import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/models/campus_plan_preferences.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/services/campus_planner.dart';

ScheduleEntry entry(int day, int start, {
  ScheduleEntryType type = ScheduleEntryType.class_,
  bool recurring = true,
}) => ScheduleEntry(
  title: 'Course $day-$start',
  dayOfWeek: day,
  startMinutes: start,
  endMinutes: start + 60,
  type: type,
  isRecurring: recurring,
);

void main() {
  const planner = CampusPlanner();
  const prefs = CampusPlanPreferences(
    commuteMinutes: 40,
    preparationMinutes: 45,
    arrivalBufferMinutes: 15,
  );

  test('chooses the earliest valid class, skips study blocks and undated entries', () {
    final now = DateTime(2026, 12, 28, 8); // Monday.
    final lab = entry(1, 600, type: ScheduleEntryType.lab);
    final entries = [
      entry(1, 720),
      entry(1, 540, type: ScheduleEntryType.study),
      entry(1, 550, recurring: false),
      lab,
    ];
    expect(planner.nextClass(entries, now)?.entry, lab);
    final plan = planner.nextMorning(entries, now, prefs)!;
    expect(plan.wakeAt, DateTime(2026, 12, 28, 8, 20));
    expect(plan.leaveAt, DateTime(2026, 12, 28, 9, 5));
    expect(plan.arriveAt, DateTime(2026, 12, 28, 9, 45));
  });

  test('later classes today do not reset the morning plan', () {
    final now = DateTime(2026, 12, 28, 10);
    final afternoon = entry(1, 720);
    final tomorrow = entry(2, 540);
    final entries = [entry(1, 540), afternoon, tomorrow];
    expect(planner.nextClass(entries, now)?.entry, afternoon);
    expect(planner.nextMorning(entries, now, prefs)?.firstClass.entry, tomorrow);
  });

  test('wraps to the same weekday next week after class starts', () {
    final now = DateTime(2026, 12, 28, 10);
    expect(
      planner.nextClass([entry(1, 540)], now)?.startsAt,
      DateTime(2027, 1, 4, 9),
    );
  });

  test('handles wake-up and departure on the previous calendar day', () {
    final now = DateTime(2026, 12, 27, 20);
    final plan = planner.nextMorning([entry(1, 30)], now, prefs)!;
    expect(plan.wakeAt, DateTime(2026, 12, 27, 22, 50));
    expect(plan.leaveAt, DateTime(2026, 12, 27, 23, 35));
  });

  test('no eligible classes returns no plan', () {
    final now = DateTime(2026, 12, 28);
    final entries = [entry(1, 540, recurring: false), entry(1, 600, type: ScheduleEntryType.break_)];
    expect(planner.nextClass(entries, now), isNull);
    expect(planner.nextMorning(entries, now, prefs), isNull);
  });

  test('preference JSON round trip and invalid fields fall back', () {
    final restored = CampusPlanPreferences.fromJson(prefs.toJson());
    expect(restored.toJson(), prefs.toJson());
    expect(
      CampusPlanPreferences.fromJson({'commuteMinutes': -3, 'preparationMinutes': 'bad'}).toJson(),
      const CampusPlanPreferences().toJson(),
    );
  });
}
