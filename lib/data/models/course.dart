import 'package:uuid/uuid.dart';

class Course {
  final String id;
  final String title;
  final String code;
  final double credits;
  final String gradeLabel;
  final bool clearanceMode;

  Course({
    String? id,
    required this.title,
    this.code = '',
    required this.credits,
    required this.gradeLabel,
    this.clearanceMode = false,
  }) : id = id ?? const Uuid().v4();

  double effectivePoints(Map<String, double> gradingScale) {
    double points = gradingScale[gradeLabel] ?? 0.0;
    if (clearanceMode && points > 3.00) {
      points = 3.00;
    }
    return points;
  }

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
