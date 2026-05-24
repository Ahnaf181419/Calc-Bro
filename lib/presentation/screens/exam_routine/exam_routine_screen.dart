import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_countdown_widget.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_dialog.dart';
import 'package:calc_bro/presentation/widgets/exam/study_progress_bar.dart';
import 'package:calc_bro/presentation/screens/exam_routine/tabs/exam_calendar_tab.dart';
import 'package:calc_bro/presentation/screens/exam_routine/tabs/exam_timeline_tab.dart';
import 'package:calc_bro/presentation/screens/exam_routine/tabs/exam_week_tab.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Three-tab exam dashboard: Calendar (calendar grid), Timeline
// (chronological list with gap indicators), and Week (day-by-day
// breakdown). Next-exam preview card header.
class ExamRoutineScreen extends StatefulWidget {
  const ExamRoutineScreen({super.key});

  @override
  State<ExamRoutineScreen> createState() => _ExamRoutineScreenState();
}

class _ExamRoutineScreenState extends State<ExamRoutineScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ExamProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white24,
                strokeWidth: 2,
              ),
            );
          }

          return Column(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Exam Routine',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Track your upcoming exams',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textTertiary,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showAddExamDialog(context, provider),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.glassMedium,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.glassBorder,
                              width: 0.5,
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 16, color: Colors.white54),
                              SizedBox(width: 4),
                              Text(
                                'Add',
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (provider.nextExam != null) _buildNextExamCard(provider),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.glassBorder, width: 0.5),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    dividerColor: Colors.transparent,
                    labelColor: Colors.white,
                    unselectedLabelColor: AppColors.textTertiary,
                    labelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: const [
                      Tab(text: 'Calendar'),
                      Tab(text: 'Timeline'),
                      Tab(text: 'Week'),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    ExamCalendarTab(
                      onAddExam: () =>
                          _showAddExamDialog(context, provider),
                    ),
                    ExamTimelineTab(
                      onAddExam: () =>
                          _showAddExamDialog(context, provider),
                    ),
                    ExamWeekTab(
                      onAddExam: () =>
                          _showAddExamDialog(context, provider),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Consumer<ExamProvider>(
        builder: (context, provider, _) {
          return FloatingActionButton(
            onPressed: () => _showAddExamDialog(context, provider),
            elevation: 8,
            shape: const CircleBorder(),
            child: const Icon(Icons.add, size: 28),
          );
        },
      ),
    );
  }

  // Preview card showing the nearest exam with countdown + progress bar.
  Widget _buildNextExamCard(ExamProvider provider) {
    final nextExam = provider.nextExam!;
    final examType = provider.getExamTypeById(nextExam.examTypeId);
    final daysLeft = provider.daysUntilNextExam;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: GestureDetector(
        onTap: () => context.push('/exams/${nextExam.id}'),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.glassMedium,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: (examType?.color ?? Colors.white).withValues(alpha: 0.2),
              width: 0.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Next Exam',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: examType?.color ?? Colors.white54,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.textTertiary,
                    size: 18,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                nextExam.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                '${_formatDate(nextExam.dateTime)} • ${nextExam.timeRange} • ${nextExam.venue}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              ExamCountdownWidget(daysLeft: daysLeft),
              if (nextExam.syllabus.topics.isNotEmpty) ...[
                const SizedBox(height: 12),
                StudyProgressBar(
                  progress: nextExam.syllabus.progressPercentage,
                  studiedTopics: nextExam.syllabus.studiedTopics,
                  totalTopics: nextExam.syllabus.totalTopics,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Opens ExamDialog to create a new exam.
  void _showAddExamDialog(BuildContext context, ExamProvider provider) {
    showDialog(
      context: context,
      builder: (context) => ExamDialog(
        examTypes: provider.examTypes,
        onSave: (exam) {
          provider.addExam(exam);
        },
      ),
    );
  }

  // Inline formatter (avoids importing DateFormatters just for one use).
  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[dt.weekday - 1]}, ${months[dt.month]} ${dt.day}';
  }
}
