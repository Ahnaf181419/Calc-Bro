import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_card.dart';
import 'package:calc_bro/presentation/widgets/exam/empty_exam_state.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_gap_indicator.dart';

// Chronological list of upcoming exams with gap indicators between them.
class ExamTimelineTab extends StatelessWidget {
  final VoidCallback? onAddExam;

  const ExamTimelineTab({super.key, this.onAddExam});

  @override
  Widget build(BuildContext context) {
    return Consumer<ExamProvider>(
      builder: (context, provider, _) {
        final upcoming = provider.upcomingExams;

        if (upcoming.isEmpty) {
          return EmptyExamState(onAdd: onAddExam);
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: upcoming.length * 2 - 1,
          itemBuilder: (context, index) {
            if (index.isOdd) {
              final gapDays = provider.getGapDays(
                upcoming[index ~/ 2 - 1],
                upcoming[index ~/ 2],
              );
              return ExamGapIndicator(gapDays: gapDays);
            }

            final exam = upcoming[index ~/ 2];
            final examType = provider.getExamTypeById(exam.examTypeId);
            final daysLeft = provider.getDaysUntilExam(exam);

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ExamCard(
                exam: exam,
                examType: examType,
                daysLeft: daysLeft,
                onTap: () => context.push('/exams/${exam.id}'),
              ),
            );
          },
        );
      },
    );
  }
}
