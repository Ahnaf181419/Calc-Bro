class GradingUtils {
  static const double passingGradePoints = 2.0;

  static double gradeLabelToPoint(String label, Map<String, double> scale) {
    return scale[label] ?? 0.0;
  }

  static double calculateGpa(
    List<({double credits, String gradeLabel, bool clearanceMode})> courses,
    Map<String, double> scale,
  ) {
    if (courses.isEmpty) return 0.0;

    double totalCredits = 0.0;
    double totalQualityPoints = 0.0;

    for (final course in courses) {
      double points = gradeLabelToPoint(course.gradeLabel, scale);
      if (course.clearanceMode && points > 3.00) {
        points = 3.00;
      }
      totalCredits += course.credits;
      totalQualityPoints += points * course.credits;
    }

    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  static double calculateCgpa(
    List<({double totalCredits, double totalQualityPoints})> semesters,
  ) {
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
    return requiredQp / nextSemesterCredits;
  }

  static String getGradeLabel(double gpa, Map<String, double> scale) {
    final sorted = scale.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    for (final entry in sorted) {
      if (gpa >= entry.value) return entry.key;
    }
    return scale.entries.last.key;
  }

  static String getGradeDescription(
    String label,
    Map<String, double> scale,
  ) {
    final points = gradeLabelToPoint(label, scale);
    return '$label (${points.toStringAsFixed(2)})';
  }

  static List<double> get availableCredits => [0.75, 1.0, 1.5, 2.0, 3.0, 4.0];
}
