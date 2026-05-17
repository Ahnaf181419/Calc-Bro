import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_card.dart';
import 'package:calc_bro/theme/app_theme.dart';

void main() {
  Widget buildWidget(ExamCard card) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(
        body: SingleChildScrollView(child: card),
      ),
    );
  }

  testWidgets('ExamCard renders title', (tester) async {
    final exam = Exam(
      title: 'CSE 3101 Midterm',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
      venue: 'Room 601',
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Midterm', colorValue: 0xFFFFD60A),
      daysLeft: 5,
    )));

    expect(find.text('CSE 3101 Midterm'), findsOneWidget);
  });

  testWidgets('ExamCard renders venue', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
      venue: 'Room 601, Level 6',
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Midterm', colorValue: 0xFFFFD60A),
      daysLeft: 3,
    )));

    expect(find.text('Room 601, Level 6'), findsOneWidget);
  });

  testWidgets('ExamCard renders exam type chip', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Final', colorValue: 0xFFFF453A),
      daysLeft: 7,
    )));

    expect(find.textContaining('Final'), findsOneWidget);
  });

  testWidgets('ExamCard renders countdown badge', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Quiz', colorValue: 0xFF5AC8FA),
      daysLeft: 3,
    )));

    expect(find.text('3 d'), findsOneWidget);
  });

  testWidgets('ExamCard renders Today for 0 days left', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Quiz', colorValue: 0xFF5AC8FA),
      daysLeft: 0,
    )));

    expect(find.text('Today'), findsOneWidget);
  });

  testWidgets('ExamCard renders Done for completed exam', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
      isCompleted: true,
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Quiz', colorValue: 0xFF5AC8FA),
      daysLeft: -5,
    )));

    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('ExamCard renders course code when present', (tester) async {
    final exam = Exam(
      title: 'Data Structures',
      courseCode: 'CSE 3101',
      examTypeId: 'type1',
      dateTime: DateTime(2026, 5, 15, 9, 0),
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: ExamType(name: 'Midterm', colorValue: 0xFFFFD60A),
      daysLeft: 5,
    )));

    expect(find.text('CSE 3101'), findsOneWidget);
  });

  testWidgets('ExamCard handles null exam type', (tester) async {
    final exam = Exam(
      title: 'Test Exam',
      examTypeId: 'unknown',
      dateTime: DateTime(2026, 5, 15, 9, 0),
    );

    await tester.pumpWidget(buildWidget(ExamCard(
      exam: exam,
      examType: null,
      daysLeft: 5,
    )));

    expect(find.text('Unknown'), findsOneWidget);
    expect(find.text('Test Exam'), findsOneWidget);
  });
}
