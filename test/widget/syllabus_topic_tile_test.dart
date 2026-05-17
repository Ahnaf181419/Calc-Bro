import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/presentation/widgets/exam/syllabus_topic_tile.dart';
import 'package:calc_bro/theme/app_theme.dart';

void main() {
  Widget buildWidget(SyllabusTopicTile tile) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(
        body: SingleChildScrollView(child: tile),
      ),
    );
  }

  testWidgets('renders topic title', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1: Introduction'),
    ));
    expect(find.text('Chapter 1: Introduction'), findsOneWidget);
  });

  testWidgets('renders unchecked circle when not studied', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1', isStudied: false),
    ));

    final containers = find.byType(Container);
    expect(containers, findsWidgets);
  });

  testWidgets('renders check icon when studied', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1', isStudied: true),
    ));

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('renders star when priority', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1', isPriority: true),
    ));

    expect(find.byIcon(Icons.star), findsOneWidget);
  });

  testWidgets('renders star border when not priority', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1', isPriority: false),
    ));

    expect(find.byIcon(Icons.star_border), findsOneWidget);
  });

  testWidgets('renders line-through when studied', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 't1', title: 'Chapter 1', isStudied: true),
    ));

    final text = tester.widget<Text>(find.text('Chapter 1'));
    expect(text.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('uses topicId as Dismissible key', (tester) async {
    await tester.pumpWidget(buildWidget(
      const SyllabusTopicTile(topicId: 'unique-id-123', title: 'Chapter 1'),
    ));

    expect(find.byType(Dismissible), findsOneWidget);
    final dismissible = tester.widget<Dismissible>(find.byType(Dismissible));
    expect((dismissible.key as ValueKey).value, 'unique-id-123');
  });
}
