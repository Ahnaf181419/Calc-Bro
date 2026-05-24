// Utility class for all GPA/CGPA calculations and grade conversions.
// Supports configurable grading scales for different university systems.
class GradingUtils {
  // Minimum grade point required to pass a course (e.g., D = 2.0).
  static const double passingGradePoints = 2.0;

  // Looks up the numeric point value for a grade label (e.g., "A+" -> 4.0).
  static double gradeLabelToPoint(String label, Map<String, double> scale) {
    return scale[label] ?? 0.0;
  }

  // Calculates GPA for a single semester's courses.
  // Each course specifies its credits, grade label, and whether clearance mode
  // applies (caps grade points at 3.00 for retaken courses).
  static double calculateGpa(
    List<({double credits, String gradeLabel, bool clearanceMode})> courses,
    Map<String, double> scale,
  ) {
    if (courses.isEmpty) return 0.0;

    double totalCredits = 0.0;
    double totalQualityPoints = 0.0;

    for (final course in courses) {
      double points = gradeLabelToPoint(course.gradeLabel, scale);
      // In clearance mode, grades above B (3.00) are capped at 3.00.
      // This reflects the policy that retaken courses only count up to a B.
      if (course.clearanceMode && points > 3.00) {
        points = 3.00;
      }
      totalCredits += course.credits;
      totalQualityPoints += points * course.credits;
    }

    if (totalCredits == 0) return 0.0;
    return totalQualityPoints / totalCredits;
  }

  // Calculates cumulative CGPA across all semesters.
  // Each semester provides its total credits and quality points (pre-computed).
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

  // Calculates the GPA needed next semester to reach a target CGPA.
  // Formula: (targetCGPA * totalCreditsAfter - currentQP) / nextSemesterCredits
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

  // Converts a numeric GPA back to the nearest letter grade label.
  // Sorts the scale descending and picks the first entry the GPA meets.
  static String getGradeLabel(double gpa, Map<String, double> scale) {
    final sorted = scale.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    for (final entry in sorted) {
      if (gpa >= entry.value) return entry.key;
    }
    return scale.entries.last.key;
  }

  // Returns a human-readable string for a grade label (e.g., "A+ (4.00)").
  static String getGradeDescription(
    String label,
    Map<String, double> scale,
  ) {
    final points = gradeLabelToPoint(label, scale);
    return '$label (${points.toStringAsFixed(2)})';
  }

  // Standard credit hour options available in the course dialog.
  static List<double> get availableCredits => [0.75, 1.0, 1.5, 2.0, 3.0, 4.0];
}
