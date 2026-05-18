import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/presentation/widgets/cgpa_card.dart';

void main() {
  Widget buildWidget({
    double cgpa = 3.50,
    double totalCredits = 30.0,
    int totalSemesters = 4,
    String gradeLabel = 'A-',
    VoidCallback? onChartPressed,
    VoidCallback? onTargetPressed,
  }) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: SingleChildScrollView(
        child: CgpaCard(
          cgpa: cgpa,
          totalCredits: totalCredits,
          totalSemesters: totalSemesters,
          gradeLabel: gradeLabel,
          onChartPressed: onChartPressed,
          onTargetPressed: onTargetPressed,
        ),
      ),
    );
  }

  testWidgets('renders CGPA value correctly', (tester) async {
    await tester.pumpWidget(buildWidget(cgpa: 3.75, gradeLabel: 'A'));
    expect(find.text('3.75'), findsOneWidget);
  });

  testWidgets('renders / 4.00 label', (tester) async {
    await tester.pumpWidget(buildWidget());
    expect(find.text('/ 4.00'), findsOneWidget);
  });

  testWidgets('renders total credits chip', (tester) async {
    await tester.pumpWidget(buildWidget(totalCredits: 30.0));
    expect(find.text('30.0 cr'), findsOneWidget);
  });

  testWidgets('renders semester count chip', (tester) async {
    await tester.pumpWidget(buildWidget(totalSemesters: 4));
    expect(find.text('4 sem'), findsOneWidget);
  });

  testWidgets('renders grade label A- for 3.50', (tester) async {
    await tester.pumpWidget(buildWidget(cgpa: 3.50, gradeLabel: 'A-'));
    expect(find.text('A-'), findsOneWidget);
  });

  testWidgets('renders grade label B+ for 3.25', (tester) async {
    await tester.pumpWidget(buildWidget(cgpa: 3.25, gradeLabel: 'B+'));
    expect(find.text('B+'), findsOneWidget);
  });

  testWidgets('Trend button is tappable', (tester) async {
    bool pressed = false;
    await tester.pumpWidget(buildWidget(
      onChartPressed: () => pressed = true,
    ));
    await tester.tap(find.text('Trend'));
    expect(pressed, true);
  });

  testWidgets('Target button is tappable', (tester) async {
    bool pressed = false;
    await tester.pumpWidget(buildWidget(
      onTargetPressed: () => pressed = true,
    ));
    await tester.tap(find.text('Target'));
    expect(pressed, true);
  });

  testWidgets('renders Cumulative GPA label', (tester) async {
    await tester.pumpWidget(buildWidget());
    expect(find.text('Cumulative GPA'), findsOneWidget);
  });
}
