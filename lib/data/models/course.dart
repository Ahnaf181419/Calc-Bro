import 'package:uuid/uuid.dart';

// Represents a single course within a semester, with its credits and grade.
// Supports clearance mode for retaken courses that cap grade points at 3.00.
class Course {
  final String id;
  final String title;
  final String code; // Course code (e.g., "CSE 101").
  final double credits;
  final String gradeLabel; // Letter grade (e.g., "A+", "B").
  final bool clearanceMode; // When true, caps grade at 3.00 (B equivalent).

  Course({
    String? id,
    required this.title,
    this.code = '',
    required this.credits,
    required this.gradeLabel,
    this.clearanceMode = false,
  }) : id = id ?? const Uuid().v4();

  // Returns the numeric grade points, applying the 3.00 cap in clearance mode.
  double effectivePoints(Map<String, double> gradingScale) {
    double points = gradingScale[gradeLabel] ?? 0.0;
    if (clearanceMode && points > 3.00) {
      points = 3.00;
    }
    return points;
  }

  // Quality points = grade points * credit hours.
  double qualityPoints(Map<String, double> gradingScale) =>
      effectivePoints(gradingScale) * credits;

  Course copyWith({
    String? title,
    String? code,
    double? credits,
    String? gradeLabel,
    bool? clearanceMode,
  }) {
    return Course(
      id: id,
      title: title ?? this.title,
      code: code ?? this.code,
      credits: credits ?? this.credits,
      gradeLabel: gradeLabel ?? this.gradeLabel,
      clearanceMode: clearanceMode ?? this.clearanceMode,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Course &&
        other.id == id &&
        other.title == title &&
        other.code == code &&
        other.credits == credits &&
        other.gradeLabel == gradeLabel &&
        other.clearanceMode == clearanceMode;
  }

  @override
  int get hashCode =>
      Object.hash(id, title, code, credits, gradeLabel, clearanceMode);

  // Serializes to JSON. Stores both 'grade' (legacy) and 'gradeLabel' keys
  // for backward compatibility with earlier versions.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'code': code,
      'credits': credits,
      'grade': gradeLabel,
      'gradeLabel': gradeLabel,
      'clearanceMode': clearanceMode,
    };
  }

  // Deserializes from JSON, falling back to legacy 'grade' key.
  factory Course.fromJson(Map<String, dynamic> json) {
    final gradeLabel = json['gradeLabel'] as String? ??
        json['grade'] as String? ??
        'F';
    return Course(
      id: json['id'] as String,
      title: json['title'] as String,
      code: json['code'] as String? ?? '',
      credits: (json['credits'] as num).toDouble(),
      gradeLabel: gradeLabel,
      clearanceMode: json['clearanceMode'] as bool? ?? false,
    );
  }
}
