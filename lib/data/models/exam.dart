import 'package:uuid/uuid.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';

// Represents a scheduled exam with syllabus tracking and study progress.
// Each exam belongs to an ExamType (midterm, final, quiz, etc.) and has
// a list of syllabus topics the student can track progress on.
class Exam {
  final String id;
  final String title;
  final String? courseCode;
  final String? semesterTag;
  final String examTypeId; // References ExamType.id.
  final DateTime dateTime;
  final int durationMinutes;
  final String venue;
  final SyllabusContent syllabus; // Tracks topics and study progress.
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  Exam({
    String? id,
    required this.title,
    this.courseCode,
    this.semesterTag,
    required this.examTypeId,
    required this.dateTime,
    this.durationMinutes = 120,
    this.venue = '',
    SyllabusContent? syllabus,
    this.isCompleted = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        syllabus = syllabus ?? SyllabusContent(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  // Number of calendar days until the exam (negative = overdue).
  int get daysLeft {
    final now = DateTime.now();
    final examDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final today = DateTime(now.year, now.month, now.day);
    return examDate.difference(today).inDays;
  }

  bool get isPast => dateTime.isBefore(DateTime.now());

  bool get isToday {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  // Human-readable time range (e.g., "09:00 - 11:00").
  String get timeRange {
    final end = dateTime.add(Duration(minutes: durationMinutes));
    final startStr =
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    final endStr =
        '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}';
    return '$startStr - $endStr';
  }

  Exam copyWith({
    String? title,
    String? courseCode,
    String? semesterTag,
    String? examTypeId,
    DateTime? dateTime,
    int? durationMinutes,
    String? venue,
    SyllabusContent? syllabus,
    bool? isCompleted,
    DateTime? updatedAt,
  }) {
    return Exam(
      id: id,
      title: title ?? this.title,
      courseCode: courseCode ?? this.courseCode,
      semesterTag: semesterTag ?? this.semesterTag,
      examTypeId: examTypeId ?? this.examTypeId,
      dateTime: dateTime ?? this.dateTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      venue: venue ?? this.venue,
      syllabus: syllabus ?? this.syllabus,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Exam &&
        other.id == id &&
        other.title == title &&
        other.courseCode == courseCode &&
        other.semesterTag == semesterTag &&
        other.examTypeId == examTypeId &&
        other.dateTime == dateTime &&
        other.durationMinutes == durationMinutes &&
        other.venue == venue &&
        other.syllabus == syllabus &&
        other.isCompleted == isCompleted;
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        courseCode,
        semesterTag,
        examTypeId,
        dateTime,
        durationMinutes,
        venue,
        syllabus,
        isCompleted,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'courseCode': courseCode,
      'semesterTag': semesterTag,
      'examTypeId': examTypeId,
      'dateTime': dateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'venue': venue,
      'syllabus': syllabus.toJson(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'] as String,
      title: json['title'] as String,
      courseCode: json['courseCode'] as String?,
      semesterTag: json['semesterTag'] as String?,
      examTypeId: json['examTypeId'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      durationMinutes: json['durationMinutes'] as int? ?? 120,
      venue: json['venue'] as String? ?? '',
      syllabus: json['syllabus'] != null
          ? SyllabusContent.fromJson(json['syllabus'] as Map<String, dynamic>)
          : SyllabusContent(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),
    );
  }
}
