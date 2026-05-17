import 'package:calc_bro/data/models/grade.dart';

class GradingSystem {
  static const double passingGradePoints = 2.0;

  static const Map<Grade, Map<String, dynamic>> scale = {
    Grade.aPlus: {'points': 4.00, 'minPercentage': 80, 'label': 'A+'},
    Grade.a: {'points': 3.75, 'minPercentage': 75, 'label': 'A'},
    Grade.aMinus: {'points': 3.50, 'minPercentage': 70, 'label': 'A-'},
    Grade.bPlus: {'points': 3.25, 'minPercentage': 65, 'label': 'B+'},
    Grade.b: {'points': 3.00, 'minPercentage': 60, 'label': 'B'},
    Grade.bMinus: {'points': 2.75, 'minPercentage': 55, 'label': 'B-'},
    Grade.cPlus: {'points': 2.50, 'minPercentage': 50, 'label': 'C+'},
    Grade.c: {'points': 2.25, 'minPercentage': 45, 'label': 'C'},
    Grade.d: {'points': 2.00, 'minPercentage': 40, 'label': 'D'},
    Grade.f: {'points': 0.00, 'minPercentage': 0, 'label': 'F'},
  };

  static double calculateGpa(List<({double credits, Grade grade, bool clearanceMode})> courses) {
    if (courses.isEmpty) return 0.0;

    double totalCredits = 0.0;
    double totalQualityPoints = 0.0;

    for (final course in courses) {
      double points = course.grade.points;
      if (course.clearanceMode && points > 3.00) {
        points = 3.00;
      }
      totalCredits += course.credits;
      totalQualityPoints += points * course.credits;
    }

    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  static double calculateCgpa(List<({double totalCredits, double totalQualityPoints})> semesters) {
    if (semesters.isEmpty) return 0.0;

    double totalCredits = 0.0;
    double totalQualityPoints = 0.0;

    for (final semester in semesters) {
      totalCredits += semester.totalCredits;
      totalQualityPoints += semester.totalQualityPoints;
    }

    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  static double calculateRequiredGpa({
    required double currentCgpa,
    required double currentTotalCredits,
    required double targetCgpa,
    required double nextSemesterCredits,
  }) {
    if (nextSemesterCredits == 0) return 0.0;

    final totalCreditsAfter = currentTotalCredits + nextSemesterCredits;
    final targetTotalQp = targetCgpa * totalCreditsAfter;
    final currentQp = currentCgpa * currentTotalCredits;
    final requiredQp = targetTotalQp - currentQp;
    final requiredGpa = requiredQp / nextSemesterCredits;

    return requiredGpa;
  }

  static String getGradeLabel(double gpa) {
    if (gpa >= 4.00) return 'A+';
    if (gpa >= 3.75) return 'A';
    if (gpa >= 3.50) return 'A-';
    if (gpa >= 3.25) return 'B+';
    if (gpa >= 3.00) return 'B';
    if (gpa >= 2.75) return 'B-';
    if (gpa >= 2.50) return 'C+';
    if (gpa >= 2.25) return 'C';
    if (gpa >= 2.00) return 'D';
    return 'F';
  }

  static String getGradeDescription(Grade grade) {
    return '${grade.label} (${grade.points.toStringAsFixed(2)}) - ${grade.minPercentage}%+';
  }

  static List<double> get availableCredits => [0.75, 1.0, 1.5, 2.0, 3.0, 4.0];
}
