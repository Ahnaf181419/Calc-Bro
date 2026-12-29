import 'package:calc_bro/data/models/campus_plan_preferences.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';

/// A dated instance of an existing recurring class or lab.
class ClassOccurrence {
  final ScheduleEntry entry;
  final DateTime startsAt;

  const ClassOccurrence(this.entry, this.startsAt);
}

/// A suggested morning plan, not a scheduled system alarm.
class CampusMorningPlan {
  final ClassOccurrence firstClass;
  final DateTime wakeAt;
  final DateTime leaveAt;
  final DateTime arriveAt;

  const CampusMorningPlan({
    required this.firstClass,
    required this.wakeAt,
    required this.leaveAt,
    required this.arriveAt,
  });
}

class CampusPlanner {
  const CampusPlanner();

  /// Looks ahead through one full weekly cycle. Legacy non-recurring
  /// entries have no date; they are deliberately excluded until migrated.
  List<ClassOccurrence> _classesOn(
    Iterable<ScheduleEntry> entries,
    DateTime now,
    int dayOffset,
  ) {
    final day = now.isUtc
        ? DateTime.utc(now.year, now.month, now.day + dayOffset)
        : DateTime(now.year, now.month, now.day + dayOffset);
    final result = <ClassOccurrence>[];
    for (final entry in entries) {
      if (!entry.isRecurring ||
          entry.dayOfWeek != day.weekday ||
          (entry.type != ScheduleEntryType.class_ &&
              entry.type != ScheduleEntryType.lab) ||
          entry.startMinutes < 0 ||
          entry.startMinutes >= 1440 ||
          entry.endMinutes <= entry.startMinutes ||
          entry.endMinutes > 1440) {
        continue;
      }
      final hour = entry.startMinutes ~/ 60;
      final minute = entry.startMinutes % 60;
      final startsAt = now.isUtc
          ? DateTime.utc(day.year, day.month, day.day, hour, minute)
          : DateTime(day.year, day.month, day.day, hour, minute);
      result.add(ClassOccurrence(entry, startsAt));
    }
    result.sort((a, b) {
      final time = a.startsAt.compareTo(b.startsAt);
      return time != 0 ? time : a.entry.id.compareTo(b.entry.id);
    });
    return result;
  }

  ClassOccurrence? nextClass(
    Iterable<ScheduleEntry> entries,
    DateTime now,
  ) {
    for (var offset = 0; offset <= 7; offset++) {
      for (final occurrence in _classesOn(entries, now, offset)) {
        if (occurrence.startsAt.isAfter(now)) return occurrence;
      }
    }
    return null;
  }

  /// Uses the first class of the day, not a later class after campus arrival.
  /// If the first class already started, plans the next academic morning.
  CampusMorningPlan? nextMorning(
    Iterable<ScheduleEntry> entries,
    DateTime now,
    CampusPlanPreferences preferences,
  ) {
    for (var offset = 0; offset <= 7; offset++) {
      final classes = _classesOn(entries, now, offset);
      if (classes.isEmpty) continue;
      final first = classes.first;
      if (!first.startsAt.isAfter(now)) continue;

      final arrive = first.startsAt.subtract(
        Duration(minutes: preferences.arrivalBufferMinutes),
      );
      final leave = arrive.subtract(
        Duration(minutes: preferences.commuteMinutes),
      );
      final wake = leave.subtract(
        Duration(minutes: preferences.preparationMinutes),
      );
      return CampusMorningPlan(
        firstClass: first,
        wakeAt: wake,
        leaveAt: leave,
        arriveAt: arrive,
      );
    }
    return null;
  }
}
