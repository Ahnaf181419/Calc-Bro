import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_card.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Month-view calendar with exam dots. Tapping a date shows that
// day's exams below the grid.
class ExamCalendarTab extends StatefulWidget {
  final VoidCallback? onAddExam;

  const ExamCalendarTab({super.key, this.onAddExam});

  @override
  State<ExamCalendarTab> createState() => _ExamCalendarTabState();
}

class _ExamCalendarTabState extends State<ExamCalendarTab> {
  late DateTime _currentMonth;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ExamProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            _buildMonthHeader(),
            _buildCalendarGrid(provider),
            if (_selectedDate != null)
              _buildSelectedDateExams(provider)
            else
              _buildMonthSummary(provider),
          ],
        );
      },
    );
  }

  Widget _buildMonthHeader() {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
                _selectedDate = null;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.chevron_left, color: Colors.white54, size: 20),
            ),
          ),
          Text(
            '${months[_currentMonth.month]} ${_currentMonth.year}',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
                _selectedDate = null;
              });
            },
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

  Widget _buildCalendarGrid(ExamProvider provider) {
    const dayLabels = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final firstDay = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final startWeekday = firstDay.weekday % 7;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Row(
            children: dayLabels.map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          ...List.generate(((daysInMonth + startWeekday) / 7).ceil(), (weekIndex) {
            return Row(
              children: List.generate(7, (dayIndex) {
                final dayNumber = weekIndex * 7 + dayIndex - startWeekday + 1;
                if (dayNumber < 1 || dayNumber > daysInMonth) {
                  return const Expanded(child: SizedBox(height: 44));
                }

                final date = DateTime(_currentMonth.year, _currentMonth.month, dayNumber);
                final exams = provider.getExamsForDate(date);
                final isToday = date.year == DateTime.now().year &&
                    date.month == DateTime.now().month &&
                    date.day == DateTime.now().day;
                final isSelected = _selectedDate != null &&
                    date.year == _selectedDate!.year &&
                    date.month == _selectedDate!.month &&
                    date.day == _selectedDate!.day;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDate = isSelected ? null : date;
                      });
                    },
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.1)
                            : isToday
                                ? Colors.white.withValues(alpha: 0.04)
                                : null,
                        borderRadius: BorderRadius.circular(10),
                        border: isToday
                            ? Border.all(color: Colors.white24, width: 1)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$dayNumber',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                              color: isToday ? Colors.white : AppColors.textSecondary,
                            ),
                          ),
                          if (exams.isNotEmpty)
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 3),
                              decoration: BoxDecoration(
                                color: _getExamDotColor(provider, exams),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSelectedDateExams(ExamProvider provider) {
    final exams = provider.getExamsForDate(_selectedDate!);

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(color: AppColors.glassBorder),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              '${exams.length} exam${exams.length != 1 ? 's' : ''} on this day',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: exams.length,
              itemBuilder: (context, index) {
                final exam = exams[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ExamCard(
                    exam: exam,
                    examType: provider.getExamTypeById(exam.examTypeId),
                    daysLeft: provider.getDaysUntilExam(exam),
                    onTap: () => context.push('/exams/${exam.id}'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSummary(ExamProvider provider) {
    final monthExams = provider.exams.where((e) {
      return e.dateTime.year == _currentMonth.year &&
          e.dateTime.month == _currentMonth.month;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Divider(color: AppColors.glassBorder),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.info_outline, size: 16, color: AppColors.textTertiary),
              const SizedBox(width: 8),
              Text(
                '${monthExams.length} exam${monthExams.length != 1 ? 's' : ''} this month',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getExamDotColor(ExamProvider provider, List<Exam> exams) {
    if (exams.isEmpty) return Colors.transparent;
    final exam = exams.first;
    final type = provider.getExamTypeById(exam.examTypeId);
    return type?.color ?? AppColors.info;
  }
}
