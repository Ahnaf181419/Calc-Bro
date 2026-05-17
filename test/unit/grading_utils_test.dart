import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/core/utils/grading_utils.dart';
import 'package:calc_bro/data/models/grade.dart';

void main() {
  group('Grade', () {
    test('fromLabel returns correct grade for all labels', () {
      expect(Grade.fromLabel('A+'), Grade.aPlus);
      expect(Grade.fromLabel('A'), Grade.a);
      expect(Grade.fromLabel('A-'), Grade.aMinus);
      expect(Grade.fromLabel('B+'), Grade.bPlus);
      expect(Grade.fromLabel('B'), Grade.b);
      expect(Grade.fromLabel('B-'), Grade.bMinus);
      expect(Grade.fromLabel('C+'), Grade.cPlus);
      expect(Grade.fromLabel('C'), Grade.c);
      expect(Grade.fromLabel('D'), Grade.d);
      expect(Grade.fromLabel('F'), Grade.f);
    });

    test('fromLabel returns F for unknown label', () {
      expect(Grade.fromLabel('Z'), Grade.f);
      expect(Grade.fromLabel(''), Grade.f);
    });

    test('allGrades returns all 10 grades', () {
      final grades = Grade.allGrades;
      expect(grades.length, 10);
      expect(grades.toSet().length, 10);
    });

    test('points match AUST grading scale', () {
      expect(Grade.aPlus.points, 4.00);
      expect(Grade.a.points, 3.75);
      expect(Grade.aMinus.points, 3.50);
      expect(Grade.bPlus.points, 3.25);
      expect(Grade.b.points, 3.00);
      expect(Grade.bMinus.points, 2.75);
      expect(Grade.cPlus.points, 2.50);
      expect(Grade.c.points, 2.25);
      expect(Grade.d.points, 2.00);
      expect(Grade.f.points, 0.00);
    });
  });

  group('GradingSystem.calculateGpa', () {
    test('returns 0 for empty courses', () {
      expect(GradingSystem.calculateGpa([]), 0.0);
    });

    test('calculates GPA for single course', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.a, clearanceMode: false),
      ]);
      expect(result, 3.75);
    });

    test('calculates GPA for multiple courses', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.aPlus, clearanceMode: false),
        (credits: 3.0, grade: Grade.b, clearanceMode: false),
      ]);
      expect(result, closeTo(3.50, 0.001));
    });

    test('caps grade at 3.00 when clearance mode enabled', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.aPlus, clearanceMode: true),
      ]);
      expect(result, 3.00);
    });

    test('clearance mode does not reduce grades below 3.00', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.c, clearanceMode: true),
      ]);
      expect(result, 2.25);
    });

    test('calculates GPA with weighted credits', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.aPlus, clearanceMode: false),
        (credits: 1.5, grade: Grade.bPlus, clearanceMode: false),
      ]);
      final expected = (4.00 * 3.0 + 3.25 * 1.5) / 4.5;
      expect(result, closeTo(expected, 0.001));
    });

    test('F grade contributes 0 quality points', () {
      final result = GradingSystem.calculateGpa([
        (credits: 3.0, grade: Grade.f, clearanceMode: false),
        (credits: 3.0, grade: Grade.aPlus, clearanceMode: false),
      ]);
      expect(result, closeTo(2.0, 0.001));
    });
  });

  group('GradingSystem.calculateCgpa', () {
    test('returns 0 for empty semesters', () {
      expect(GradingSystem.calculateCgpa([]), 0.0);
    });

    test('calculates CGPA across multiple semesters', () {
      final result = GradingSystem.calculateCgpa([
        (totalCredits: 12.5, totalQualityPoints: 44.375),
        (totalCredits: 13.5, totalQualityPoints: 43.875),
      ]);
      expect(result, closeTo(3.39, 0.01));
    });

    test('handles semester with 0 credits', () {
      final result = GradingSystem.calculateCgpa([
        (totalCredits: 0.0, totalQualityPoints: 0.0),
        (totalCredits: 3.0, totalQualityPoints: 12.0),
      ]);
      expect(result, closeTo(4.0, 0.001));
    });
  });

  group('GradingSystem.calculateRequiredGpa', () {
    test('returns 0 when next semester credits is 0', () {
      final result = GradingSystem.calculateRequiredGpa(
        currentCgpa: 3.50,
        currentTotalCredits: 30.0,
        targetCgpa: 3.75,
        nextSemesterCredits: 0,
      );
      expect(result, 0.0);
    });

    test('calculates required GPA correctly', () {
      final result = GradingSystem.calculateRequiredGpa(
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
      final result = GradingSystem.calculateRequiredGpa(
        currentCgpa: 2.00,
        currentTotalCredits: 60.0,
        targetCgpa: 4.00,
        nextSemesterCredits: 3.0,
      );
      expect(result, greaterThan(4.0));
    });

    test('returns negative value when target is below current CGPA', () {
      final result = GradingSystem.calculateRequiredGpa(
        currentCgpa: 4.00,
        currentTotalCredits: 30.0,
        targetCgpa: 2.00,
        nextSemesterCredits: 15.0,
      );
      expect(result, lessThan(0.0));
    });
  });

  group('GradingSystem.getGradeDescription', () {
    test('returns formatted description', () {
      final desc = GradingSystem.getGradeDescription(Grade.aPlus);
      expect(desc, contains('A+'));
      expect(desc, contains('4.00'));
      expect(desc, contains('80%'));
    });
  });

  group('GradingSystem.availableCredits', () {
    test('contains expected credit options', () {
      final credits = GradingSystem.availableCredits;
      expect(credits, [0.75, 1.0, 1.5, 2.0, 3.0, 4.0]);
    });
  });
}
