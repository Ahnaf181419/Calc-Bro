import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_card.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/presentation/widgets/exam/empty_exam_state.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Week-at-a-glance: each day column shows its exams. Navigate
// forward/backward by week with chevron buttons.
class ExamWeekTab extends StatefulWidget {
  final VoidCallback? onAddExam;

  const ExamWeekTab({super.key, this.onAddExam});

  @override
  State<ExamWeekTab> createState() => _ExamWeekTabState();
}

class _ExamWeekTabState extends State<ExamWeekTab> {
  late DateTime _weekStart;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _weekStart = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday % 7));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ExamProvider>(
      builder: (context, provider, _) {
        final weekEnd = _weekStart.add(const Duration(days: 6));

        if (provider.exams.isEmpty) {
          return EmptyExamState(onAdd: widget.onAddExam);
        }

        return Column(
          children: [
            _buildWeekHeader(weekEnd),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                children: List.generate(7, (index) {
                  final date = _weekStart.add(Duration(days: index));
                  final dayExams = provider.getExamsForDate(date);
                  final isToday = date.year == DateTime.now().year &&
                      date.month == DateTime.now().month &&
                      date.day == DateTime.now().day;

                  return _buildDayRow(date, dayExams, provider, isToday);
                }),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWeekHeader(DateTime weekEnd) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => setState(() => _weekStart = _weekStart.subtract(const Duration(days: 7))),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.chevron_left, color: Colors.white54, size: 20),
            ),
          ),
          Column(
            children: [
              Text(
                '${months[_weekStart.month]} ${_weekStart.day} - ${months[weekEnd.month]} ${weekEnd.day}, ${_weekStart.year}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => setState(() => _weekStart = _weekStart.add(const Duration(days: 7))),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.chevron_right, color: Colors.white54, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayRow(
    DateTime date,
    List<Exam> dayExams,
    ExamProvider provider,
    bool isToday,
  ) {
    const dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Text(
                  dayNames[date.weekday % 7],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isToday ? Colors.white : AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: 2),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isToday ? Colors.white.withValues(alpha: 0.1) : null,
                    shape: BoxShape.circle,
                    border: isToday
                        ? Border.all(color: Colors.white24, width: 1)
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      '${date.day}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                        color: isToday ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: dayExams.isEmpty
                ? Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.glassMedium.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  )
                : Column(
                    children: dayExams.map<Widget>((exam) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: ExamCard(
                          exam: exam,
                          examType: provider.getExamTypeById(exam.examTypeId),
                          daysLeft: provider.getDaysUntilExam(exam),
                          onTap: () => context.push('/exams/${exam.id}'),
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
}
