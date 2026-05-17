import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_countdown_widget.dart';
import 'package:calc_bro/theme/app_theme.dart';

void main() {
  Widget buildWidget(ExamCountdownWidget widget) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(body: widget),
    );
  }

  testWidgets('displays days left for future exam', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: 3),
    ));
    expect(find.text('3 DAYS LEFT'), findsOneWidget);
  });

  testWidgets('displays TODAY for 0 days left', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: 0),
    ));
    expect(find.text('TODAY'), findsOneWidget);
  });

  testWidgets('displays 1 DAY LEFT for single day', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: 1),
    ));
    expect(find.text('1 DAY LEFT'), findsOneWidget);
  });

  testWidgets('displays COMPLETED when exam is completed', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: -5, isCompleted: true),
    ));
    expect(find.text('COMPLETED'), findsOneWidget);
  });

  testWidgets('displays PAST for negative days not completed', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: -2),
    ));
    expect(find.text('PAST'), findsOneWidget);
  });

  testWidgets('displays timer icon for future exam', (tester) async {
    await tester.pumpWidget(buildWidget(
      const ExamCountdownWidget(daysLeft: 5),
    ));
    expect(find.byIcon(Icons.timer_outlined), findsOneWidget);
  });
}
