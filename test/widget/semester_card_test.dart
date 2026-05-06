import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/data/models/grade.dart';
import 'package:calc_bro/presentation/widgets/semester_card.dart';

void main() {
  Widget buildWidget({
    required Semester semester,
    int index = 0,
    VoidCallback? onTap,
    VoidCallback? onDelete,
  }) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: SingleChildScrollView(
        child: SemesterCard(
          semester: semester,
          index: index,
          onTap: onTap,
          onDelete: onDelete,
        ),
      ),
    );
  }

  Semester createSemester({
    String name = 'Year 1 Semester 1',
    List<Course>? courses,
  }) {
    return Semester(name: name, courses: courses);
  }

  testWidgets('renders semester name', (tester) async {
    final sem = createSemester(name: 'Year 2 Semester 1');
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.text('Year 2 Semester 1'), findsOneWidget);
  });

  testWidgets('renders semester index label S1', (tester) async {
    final sem = createSemester();
    await tester.pumpWidget(buildWidget(semester: sem, index: 0));
    expect(find.text('S1'), findsOneWidget);
  });

  testWidgets('renders course count when courses exist', (tester) async {
    final sem = createSemester(courses: [
      Course(title: 'A', credits: 3.0, grade: Grade.a),
      Course(title: 'B', credits: 3.0, grade: Grade.b),
      Course(title: 'C', credits: 3.0, grade: Grade.cPlus),
    ]);
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.textContaining('3 courses'), findsOneWidget);
  });

  testWidgets('renders No courses added when empty', (tester) async {
    final sem = createSemester(courses: []);
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.text('No courses added'), findsOneWidget);
  });

  testWidgets('renders GPA correctly', (tester) async {
    final sem = createSemester(courses: [
      Course(title: 'Math', credits: 3.0, grade: Grade.a),
    ]);
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.text('3.75'), findsOneWidget);
    expect(find.text('GPA'), findsOneWidget);
  });

  testWidgets('renders dash for empty semester GPA', (tester) async {
    final sem = createSemester(courses: []);
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.text('-'), findsOneWidget);
  });

  testWidgets('tap triggers callback', (tester) async {
    bool tapped = false;
    final sem = createSemester();
    await tester.pumpWidget(buildWidget(
      semester: sem,
      onTap: () => tapped = true,
    ));
    await tester.tap(find.text('Year 1 Semester 1'));
    expect(tapped, true);
  });

  testWidgets('renders chevron icon', (tester) async {
    final sem = createSemester();
    await tester.pumpWidget(buildWidget(semester: sem));
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });
}
