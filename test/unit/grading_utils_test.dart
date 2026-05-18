import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/core/utils/grading_utils.dart';

const testGradingScale = <String, double>{
  'A+': 4.0, 'A': 3.75, 'A-': 3.50,
  'B+': 3.25, 'B': 3.00, 'B-': 2.75,
  'C+': 2.50, 'C': 2.25,
  'D': 2.00,
  'F': 0.0,
};

void main() {
  group('GradingUtils.gradeLabelToPoint', () {
    test('returns correct points for all labels', () {
      expect(GradingUtils.gradeLabelToPoint('A+', testGradingScale), 4.0);
      expect(GradingUtils.gradeLabelToPoint('A', testGradingScale), 3.75);
      expect(GradingUtils.gradeLabelToPoint('A-', testGradingScale), 3.50);
      expect(GradingUtils.gradeLabelToPoint('B+', testGradingScale), 3.25);
      expect(GradingUtils.gradeLabelToPoint('B', testGradingScale), 3.00);
      expect(GradingUtils.gradeLabelToPoint('B-', testGradingScale), 2.75);
      expect(GradingUtils.gradeLabelToPoint('C+', testGradingScale), 2.50);
      expect(GradingUtils.gradeLabelToPoint('C', testGradingScale), 2.25);
      expect(GradingUtils.gradeLabelToPoint('D', testGradingScale), 2.00);
      expect(GradingUtils.gradeLabelToPoint('F', testGradingScale), 0.0);
    });

    test('returns 0 for unknown label', () {
      expect(GradingUtils.gradeLabelToPoint('Z', testGradingScale), 0.0);
      expect(GradingUtils.gradeLabelToPoint('', testGradingScale), 0.0);
    });
  });

  group('GradingUtils.getGradeLabel', () {
    test('returns correct label for point thresholds', () {
      expect(GradingUtils.getGradeLabel(4.0, testGradingScale), 'A+');
      expect(GradingUtils.getGradeLabel(3.75, testGradingScale), 'A');
      expect(GradingUtils.getGradeLabel(3.50, testGradingScale), 'A-');
      expect(GradingUtils.getGradeLabel(3.25, testGradingScale), 'B+');
      expect(GradingUtils.getGradeLabel(3.00, testGradingScale), 'B');
    });

    test('returns lowest label for 0', () {
      expect(GradingUtils.getGradeLabel(0.0, testGradingScale), 'F');
    });
  });

  group('GradingUtils.calculateGpa', () {
    test('returns 0 for empty courses', () {
      expect(GradingUtils.calculateGpa([], testGradingScale), 0.0);
    });

    test('calculates GPA for single course', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'A', clearanceMode: false),
      ], testGradingScale);
      expect(result, 3.75);
    });

    test('calculates GPA for multiple courses', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'A+', clearanceMode: false),
        (credits: 3.0, gradeLabel: 'B', clearanceMode: false),
      ], testGradingScale);
      expect(result, closeTo(3.50, 0.001));
    });

    test('caps grade at 3.00 when clearance mode enabled', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'A+', clearanceMode: true),
      ], testGradingScale);
      expect(result, 3.00);
    });

    test('clearance mode does not reduce grades below 3.00', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'C', clearanceMode: true),
      ], testGradingScale);
      expect(result, 2.25);
    });

    test('calculates GPA with weighted credits', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'A+', clearanceMode: false),
        (credits: 1.5, gradeLabel: 'B+', clearanceMode: false),
      ], testGradingScale);
      final expected = (4.00 * 3.0 + 3.25 * 1.5) / 4.5;
      expect(result, closeTo(expected, 0.001));
    });

    test('F grade contributes 0 quality points', () {
      final result = GradingUtils.calculateGpa([
        (credits: 3.0, gradeLabel: 'F', clearanceMode: false),
        (credits: 3.0, gradeLabel: 'A+', clearanceMode: false),
      ], testGradingScale);
      expect(result, closeTo(2.0, 0.001));
    });
  });

  group('GradingUtils.calculateCgpa', () {
    test('returns 0 for empty semesters', () {
      expect(GradingUtils.calculateCgpa([]), 0.0);
    });

    test('calculates CGPA across multiple semesters', () {
      final result = GradingUtils.calculateCgpa([
        (totalCredits: 12.5, totalQualityPoints: 44.375),
        (totalCredits: 13.5, totalQualityPoints: 43.875),
      ]);
      expect(result, closeTo(3.39, 0.01));
    });

    test('handles semester with 0 credits', () {
      final result = GradingUtils.calculateCgpa([
        (totalCredits: 0.0, totalQualityPoints: 0.0),
        (totalCredits: 3.0, totalQualityPoints: 12.0),
      ]);
      expect(result, closeTo(4.0, 0.001));
    });
  });

  group('GradingUtils.calculateRequiredGpa', () {
    test('returns 0 when next semester credits is 0', () {
      final result = GradingUtils.calculateRequiredGpa(
        currentCgpa: 3.50,
        currentTotalCredits: 30.0,
        targetCgpa: 3.75,
        nextSemesterCredits: 0,
      );
      expect(result, 0.0);
    });

    test('calculates required GPA correctly', () {
      final result = GradingUtils.calculateRequiredGpa(
        currentCgpa: 3.00,
        currentTotalCredits: 30.0,
        targetCgpa: 3.50,
        nextSemesterCredits: 15.0,
      );
      final totalCreditsAfter = 30.0 + 15.0;
      final targetTotalQp = 3.50 * totalCreditsAfter;
      final currentQp = 3.00 * 30.0;
      final expected = (targetTotalQp - currentQp) / 15.0;
      expect(result, closeTo(expected, 0.001));
    });

    test('returns unclamped value when required GPA exceeds 4.0', () {
      final result = GradingUtils.calculateRequiredGpa(
        currentCgpa: 2.00,
        currentTotalCredits: 60.0,
        targetCgpa: 4.00,
        nextSemesterCredits: 3.0,
      );
      expect(result, greaterThan(4.0));
    });

    test('returns negative value when target is below current CGPA', () {
      final result = GradingUtils.calculateRequiredGpa(
        currentCgpa: 4.00,
        currentTotalCredits: 30.0,
        targetCgpa: 2.00,
        nextSemesterCredits: 15.0,
      );
      expect(result, lessThan(0.0));
    });
  });

  group('GradingUtils.getGradeDescription', () {
    test('returns formatted description', () {
      final desc = GradingUtils.getGradeDescription('A+', testGradingScale);
      expect(desc, contains('A+'));
      expect(desc, contains('4.00'));
    });
  });

  group('GradingUtils.availableCredits', () {
    test('contains expected credit options', () {
      final credits = GradingUtils.availableCredits;
      expect(credits, [0.75, 1.0, 1.5, 2.0, 3.0, 4.0]);
    });
  });
}
