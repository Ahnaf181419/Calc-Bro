import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

// Type of a weekly schedule block (class, lab, self-study, break, or custom).
enum ScheduleEntryType { class_, lab, study, break_, custom }

// A single time block on the weekly schedule (e.g., "Mon 9:00-10:30 Class").
// Start/end times are stored as minutes from midnight for easy comparison.
class ScheduleEntry {
  final String id;
  final String title;
  final int dayOfWeek; // 1=Monday .. 7=Sunday.
  final int startMinutes; // Minutes from midnight (e.g., 540 = 9:00 AM).
  final int endMinutes; // Minutes from midnight.
  final ScheduleEntryType type;
  final String? venue;
  final String? courseCode;
  final int color; // ARGB color for the schedule block.
  final bool isRecurring; // Whether this repeats weekly.

  ScheduleEntry({
    String? id,
    required this.title,
    required this.dayOfWeek,
    required this.startMinutes,
    required this.endMinutes,
    required this.type,
    this.venue,
    this.courseCode,
    int? color,
    this.isRecurring = true,
  })  : id = id ?? const Uuid().v4(),
        color = color ?? defaultColorForType(type);

  // Returns a default color based on the schedule entry type.
  static int defaultColorForType(ScheduleEntryType type) {
    switch (type) {
      case ScheduleEntryType.class_:
        return 0xFF0A84FF;
      case ScheduleEntryType.lab:
        return 0xFF30D158;
      case ScheduleEntryType.study:
        return 0xFFFFD60A;
      case ScheduleEntryType.break_:
        return 0xFF636366;
      case ScheduleEntryType.custom:
        return 0xFFFF9F0A;
    }
  }

  // Returns the Material icon for the entry type.
  static IconData iconForType(ScheduleEntryType type) {
    switch (type) {
      case ScheduleEntryType.class_:
        return Icons.school;
      case ScheduleEntryType.lab:
        return Icons.science;
      case ScheduleEntryType.study:
        return Icons.book;
      case ScheduleEntryType.break_:
        return Icons.coffee;
      case ScheduleEntryType.custom:
        return Icons.label;
    }
  }

  // Human-readable label for the entry type.
  static String labelForType(ScheduleEntryType type) {
    switch (type) {
      case ScheduleEntryType.class_:
        return 'Class';
      case ScheduleEntryType.lab:
        return 'Lab';
      case ScheduleEntryType.study:
        return 'Study';
      case ScheduleEntryType.break_:
        return 'Break';
      case ScheduleEntryType.custom:
        return 'Custom';
    }
  }

  static const List<String> dayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  String get dayName => dayNames[dayOfWeek - 1];

  String get startTimeFormatted => formatMinutes(startMinutes);
  String get endTimeFormatted => formatMinutes(endMinutes);
  String get timeRangeFormatted => '$startTimeFormatted – $endTimeFormatted';

  // Converts minutes-from-midnight to a 12-hour time string (e.g., 540 -> "9:00 AM").
  static String formatMinutes(int minutes) {
    final hour24 = minutes ~/ 60;
    final minute = minutes % 60;
    final hour = hour24 == 0 ? 12 : (hour24 > 12 ? hour24 - 12 : hour24);
    final ampm = hour24 >= 12 ? 'PM' : 'AM';
    return '$hour:${minute.toString().padLeft(2, '0')} $ampm';
  }

  int get durationMinutes => endMinutes - startMinutes;

  ScheduleEntry copyWith({
    String? title,
    int? dayOfWeek,
    int? startMinutes,
    int? endMinutes,
    ScheduleEntryType? type,
    String? venue,
    String? courseCode,
    int? color,
    bool? isRecurring,
  }) {
    return ScheduleEntry(
      id: id,
      title: title ?? this.title,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      type: type ?? this.type,
      venue: venue ?? this.venue,
      courseCode: courseCode ?? this.courseCode,
      color: color ?? this.color,
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleEntry &&
        other.id == id &&
        other.title == title &&
        other.dayOfWeek == dayOfWeek &&
        other.startMinutes == startMinutes &&
        other.endMinutes == endMinutes &&
        other.type == type &&
        other.venue == venue &&
        other.courseCode == courseCode &&
        other.color == color &&
        other.isRecurring == isRecurring;
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        dayOfWeek,
        startMinutes,
        endMinutes,
        type,
        venue,
        courseCode,
        color,
        isRecurring,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'dayOfWeek': dayOfWeek,
      'startMinutes': startMinutes,
      'endMinutes': endMinutes,
      'type': type.index,
      'venue': venue,
      'courseCode': courseCode,
      'color': color,
      'isRecurring': isRecurring,
    };
  }

  factory ScheduleEntry.fromJson(Map<String, dynamic> json) {
    return ScheduleEntry(
      id: json['id'] as String,
      title: json['title'] as String,
      dayOfWeek: json['dayOfWeek'] as int,
      startMinutes: json['startMinutes'] as int,
      endMinutes: json['endMinutes'] as int,
      type: ScheduleEntryType.values[json['type'] as int],
      venue: json['venue'] as String?,
      courseCode: json['courseCode'] as String?,
      color: json['color'] as int?,
      isRecurring: json['isRecurring'] as bool? ?? true,
    );
  }
}
