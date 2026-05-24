import 'package:uuid/uuid.dart';

// Type of timer session in the Pomodoro-style study timer.
enum SessionType { focus, shortBreak, longBreak }

// A recorded study timer session with start/end times and type.
// Used for tracking study hours and generating stats.
class StudySession {
  final String id;
  final String? courseCode; // Optional link to a course being studied.
  final DateTime startTime;
  final DateTime endTime;
  final int durationMinutes;
  final SessionType type;

  StudySession({
    String? id,
    this.courseCode,
    required this.startTime,
    required this.endTime,
    required this.durationMinutes,
    required this.type,
  }) : id = id ?? const Uuid().v4();

  StudySession copyWith({
    String? courseCode,
    DateTime? startTime,
    DateTime? endTime,
    int? durationMinutes,
    SessionType? type,
  }) {
    return StudySession(
      id: id,
      courseCode: courseCode ?? this.courseCode,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      type: type ?? this.type,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StudySession &&
        other.id == id &&
        other.courseCode == courseCode &&
        other.startTime == startTime &&
        other.endTime == endTime &&
        other.durationMinutes == durationMinutes &&
        other.type == type;
  }

  @override
  int get hashCode => Object.hash(
        id,
        courseCode,
        startTime,
        endTime,
        durationMinutes,
        type,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseCode': courseCode,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'type': type.index,
    };
  }

  factory StudySession.fromJson(Map<String, dynamic> json) {
    return StudySession(
      id: json['id'] as String,
      courseCode: json['courseCode'] as String?,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      durationMinutes: json['durationMinutes'] as int,
      type: SessionType.values[json['type'] as int],
    );
  }
}
