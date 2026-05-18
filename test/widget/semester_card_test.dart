import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/presentation/widgets/semester_card.dart';

const testGradingScale = <String, double>{
  'A+': 4.0, 'A': 3.75, 'A-': 3.50,
  'B+': 3.25, 'B': 3.00, 'B-': 2.75,
  'C+': 2.50, 'C': 2.25,
  'D': 2.00,
  'F': 0.0,
};

void main() {
  Widget buildWidget({
    required Semester semester,
    int index = 0,
    VoidCallback? onTap,
  }) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: SingleChildScrollView(
        child: SemesterCard(
          semester: semester,
          gradingScale: testGradingScale,
          index: index,
          onTap: onTap,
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
      Course(title: 'A', credits: 3.0, gradeLabel: 'A'),
      Course(title: 'B', credits: 3.0, gradeLabel: 'B'),
      Course(title: 'C', credits: 3.0, gradeLabel: 'C+'),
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
      Course(title: 'Math', credits: 3.0, gradeLabel: 'A'),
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
