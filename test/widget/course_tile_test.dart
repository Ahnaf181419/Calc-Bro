import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/presentation/widgets/course_tile.dart';

const testGradingScale = <String, double>{
  'A+': 4.0, 'A': 3.75, 'A-': 3.50,
  'B+': 3.25, 'B': 3.00, 'B-': 2.75,
  'C+': 2.50, 'C': 2.25,
  'D': 2.00,
  'F': 0.0,
};

void main() {
  Widget buildWidget({
    required Course course,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
    VoidCallback? onToggleClearance,
  }) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: SingleChildScrollView(
        child: CourseTile(
          course: course,
          gradingScale: testGradingScale,
          onEdit: onEdit,
          onDelete: onDelete,
          onToggleClearance: onToggleClearance,
        ),
      ),
    );
  }

  testWidgets('renders course title', (tester) async {
    final course = Course(
      title: 'Data Structures',
      code: 'CSE 2101',
      credits: 3.0,
      gradeLabel: 'A',
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.text('Data Structures'), findsOneWidget);
  });

  testWidgets('renders course code', (tester) async {
    final course = Course(
      title: 'Physics',
      code: 'PHYS 1101',
      credits: 3.0,
      gradeLabel: 'B',
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.text('PHYS 1101'), findsOneWidget);
  });

  testWidgets('renders credit hours', (tester) async {
    final course = Course(
      title: 'Math',
      code: 'MATH 1101',
      credits: 3.0,
      gradeLabel: 'A+',
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.textContaining('3.0 cr'), findsOneWidget);
  });

  testWidgets('renders grade badge', (tester) async {
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A+',
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.text('A+'), findsOneWidget);
  });

  testWidgets('renders CLR badge when clearance mode enabled', (tester) async {
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A+',
      clearanceMode: true,
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.text('CLR'), findsOneWidget);
  });

  testWidgets('no CLR badge when clearance mode disabled', (tester) async {
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A+',
      clearanceMode: false,
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.text('CLR'), findsNothing);
  });

  testWidgets('renders effective points', (tester) async {
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A',
    );
    await tester.pumpWidget(buildWidget(course: course));
    expect(find.textContaining('pts'), findsOneWidget);
  });

  testWidgets('tap triggers onEdit callback', (tester) async {
    bool edited = false;
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A',
    );
    await tester.pumpWidget(buildWidget(
      course: course,
      onEdit: () => edited = true,
    ));
    await tester.tap(find.text('Test'));
    expect(edited, true);
  });

  testWidgets('popup menu has edit, clearance, delete options', (tester) async {
    final course = Course(
      title: 'Test',
      credits: 3.0,
      gradeLabel: 'A',
    );
    await tester.pumpWidget(buildWidget(course: course));
    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Enable Clearance'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
  });
}
