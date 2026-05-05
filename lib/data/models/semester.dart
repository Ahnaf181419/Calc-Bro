import 'package:uuid/uuid.dart';
import 'package:calc_bro/data/models/course.dart';

class Semester {
  final String id;
  final String name;
  final List<Course> courses;

  Semester({
    String? id,
    required this.name,
    List<Course>? courses,
  })  : id = id ?? const Uuid().v4(),
        courses = courses ?? [];

  double get totalCredits {
    return courses.fold(0.0, (sum, course) => sum + course.credits);
  }

  double get totalQualityPoints {
    return courses.fold(0.0, (sum, course) => sum + course.qualityPoints);
  }

  double get gpa {
    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  bool get isEmpty => courses.isEmpty;

  Semester copyWith({
    String? name,
    List<Course>? courses,
  }) {
    return Semester(
      id: id,
      name: name ?? this.name,
      courses: courses ?? this.courses,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'courses': courses.map((c) => c.toJson()).toList(),
    };
  }

  factory Semester.fromJson(Map<String, dynamic> json) {
    return Semester(
      id: json['id'] as String,
      name: json['name'] as String,
      courses: (json['courses'] as List<dynamic>?)
              ?.map((c) => Course.fromJson(c as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
