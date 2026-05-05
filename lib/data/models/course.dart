import 'package:uuid/uuid.dart';
import 'package:calc_bro/data/models/grade.dart';

class Course {
  final String id;
  final String title;
  final String code;
  final double credits;
  final Grade grade;
  final bool clearanceMode;

  Course({
    String? id,
    required this.title,
    this.code = '',
    required this.credits,
    required this.grade,
    this.clearanceMode = false,
  }) : id = id ?? const Uuid().v4();

  double get effectivePoints {
    if (clearanceMode && grade.points > 3.00) {
      return 3.00;
    }
    return grade.points;
  }

  double get qualityPoints => effectivePoints * credits;

  Course copyWith({
    String? title,
    String? code,
    double? credits,
    Grade? grade,
    bool? clearanceMode,
  }) {
    return Course(
      id: id,
      title: title ?? this.title,
      code: code ?? this.code,
      credits: credits ?? this.credits,
      grade: grade ?? this.grade,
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
        other.grade == grade &&
        other.clearanceMode == clearanceMode;
  }

  @override
  int get hashCode => Object.hash(id, title, code, credits, grade, clearanceMode);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'code': code,
      'credits': credits,
      'grade': grade.label,
      'clearanceMode': clearanceMode,
    };
  }

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      title: json['title'] as String,
      code: json['code'] as String? ?? '',
      credits: (json['credits'] as num).toDouble(),
      grade: Grade.fromLabel(json['grade'] as String),
      clearanceMode: json['clearanceMode'] as bool? ?? false,
    );
  }
}
