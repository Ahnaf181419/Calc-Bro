import 'package:uuid/uuid.dart';
import 'package:calc_bro/data/models/course.dart';

// Represents a single academic semester containing a list of enrolled courses.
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

  // Sum of all course credits in this semester.
  double totalCredits(Map<String, double> gradingScale) {
    return courses.fold(0.0, (sum, course) => sum + course.credits);
  }

  // Sum of (credits * grade points) across all courses.
  double totalQualityPoints(Map<String, double> gradingScale) {
    return courses.fold(
        0.0, (sum, course) => sum + course.qualityPoints(gradingScale));
  }

  // GPA = total quality points / total credits.
  double gpa(Map<String, double> gradingScale) {
    final credits = totalCredits(gradingScale);
    if (credits == 0) return 0.0;
    return totalQualityPoints(gradingScale) / credits;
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

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Semester &&
        other.id == id &&
        other.name == name &&
        _listEquals(other.courses, courses);
  }

  @override
  int get hashCode => Object.hash(id, name, Object.hashAll(courses));

  // Deep equality check for Course lists.
  static bool _listEquals(List<Course> a, List<Course> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  // Serializes semester to a JSON-compatible map for persistence.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'courses': courses.map((c) => c.toJson()).toList(),
    };
  }

  // Deserializes a semester from stored JSON data.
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
