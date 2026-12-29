import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/providers/profile_provider.dart';
import 'package:calc_bro/presentation/providers/task_provider.dart';
import 'package:calc_bro/presentation/widgets/cgpa_card.dart';
import 'package:calc_bro/presentation/widgets/semester_card.dart';
import 'package:calc_bro/presentation/widgets/study/study_card.dart';
import 'package:calc_bro/presentation/widgets/dashboard/tasks_card.dart';
import 'package:calc_bro/presentation/widgets/dashboard/flashcard_review_card.dart';
import 'package:calc_bro/presentation/widgets/dashboard/schedule_card.dart';
import 'package:calc_bro/presentation/widgets/dashboard/campus_plan_card.dart';
import 'package:calc_bro/theme/app_theme.dart';
import 'package:calc_bro/core/utils/grading_utils.dart';

// Main home tab. Shows CGPA summary, next exam, study timer,
// flashcard review, today's schedule, tasks, and semester list.
// Serves as the hub linking all features.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text('StudyBro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddSemesterDialog(context),
          ),
        ],
      ),
      drawer: const _AppDrawer(),
      body: Consumer3<CgpaProvider, ExamProvider, TaskProvider>(
        builder: (context, cgpaProvider, examProvider, taskProvider, _) {
          if (cgpaProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.info),
            );
          }

          return RefreshIndicator(
            color: AppColors.info,
            backgroundColor: AppColors.surface,
            onRefresh: () async {},
            child: ListView(
              padding: const EdgeInsets.only(bottom: 100),
              children: [
                const CampusPlanCard(),
                if (cgpaProvider.semesters.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CgpaCard(
                      cgpa: cgpaProvider.cgpa,
                      totalCredits: cgpaProvider.totalCredits,
                      totalSemesters: cgpaProvider.totalSemesters,
                      gradeLabel: GradingUtils.getGradeLabel(
                        cgpaProvider.cgpa,
                        cgpaProvider.gradingScale,
                      ),
                    ),
                  ),
                ],
                _buildNextExamCard(context, examProvider),
                const StudyCard(),
                const FlashcardReviewCard(),
                _buildQuickStatsRow(context, cgpaProvider, examProvider, taskProvider),
                const ScheduleCard(),
                const SizedBox(height: 12),
                TasksCard(
                  upcomingTasks: taskProvider.upcomingTasks,
                  pendingCount: taskProvider.pendingTasks.length,
                  overdueCount: taskProvider.overdueTasks.length,
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Semesters',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      if (cgpaProvider.semesters.isNotEmpty)
                        TextButton(
                          onPressed: () => context.go('/grades'),
                          child: const Text('View Chart'),
                        ),
                    ],
                  ),
                ),
                if (cgpaProvider.semesters.isEmpty)
                  _buildEmptyState(context)
                else
                  ...cgpaProvider.semesters.map(
                    (semester) => SemesterCard(
                      semester: semester,
                      gradingScale: cgpaProvider.gradingScale,
                      onTap: () => context.go('/home/semester/${semester.id}'),
                      onDismissed: () => cgpaProvider
                          .removeSemester(semester.id),
                      onRestore: () => cgpaProvider
                          .restoreSemester(semester),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Shows the closest upcoming exam with days-remaining color coding.
  Widget _buildNextExamCard(BuildContext context, ExamProvider examProvider) {
    final nextExam = examProvider.nextExam;
    if (nextExam == null) return const SizedBox.shrink();

    final daysLeft = examProvider.daysUntilNextExam;
    final examType = examProvider.getExamTypeById(nextExam.examTypeId);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => context.go('/exams/${nextExam.id}'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: (examType?.color ?? AppColors.info)
                        .withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      examType?.icon ?? '📝',
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nextExam.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        nextExam.courseCode ?? 'No course',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      daysLeft == 0
                          ? 'Today'
                          : daysLeft == 1
                              ? 'Tomorrow'
                              : '$daysLeft days',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: daysLeft <= 1
                            ? AppColors.destructive
                            : daysLeft <= 3
                                ? AppColors.warning
                                : AppColors.info,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      nextExam.timeRange,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Row of four stat chips (semesters, exams, credits, tasks).
  Widget _buildQuickStatsRow(
    BuildContext context,
    CgpaProvider cgpaProvider,
    ExamProvider examProvider,
    TaskProvider taskProvider,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _buildStatChip(
            icon: Icons.school_outlined,
            label: '${cgpaProvider.totalSemesters} semesters',
            color: AppColors.info,
          ),
          const SizedBox(width: 8),
          _buildStatChip(
            icon: Icons.event_outlined,
            label:
                '${examProvider.upcomingExams.length} exams',
            color: AppColors.warning,
          ),
          const SizedBox(width: 8),
          _buildStatChip(
            icon: Icons.credit_card,
            label: '${cgpaProvider.totalCredits.toStringAsFixed(1)} cr',
            color: AppColors.success,
          ),
          const SizedBox(width: 8),
          _buildStatChip(
            icon: Icons.task_outlined,
            label: '${taskProvider.pendingTasks.length} tasks',
            color: AppColors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
      child: Column(
        children: [
          Icon(Icons.add_circle_outline,
              size: 48, color: AppColors.textTertiary),
          const SizedBox(height: 16),
          const Text(
            'No semesters yet',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap + to add your first semester',
            style: TextStyle(color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }

  // Inline dialog to create a new semester by name.
  void _showAddSemesterDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Semester'),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Semester Name',
            hintText: 'e.g., Year 1 Semester 1',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                context
                    .read<CgpaProvider>()
                    .addSemester(controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// Slide-out navigation — right now it mirrors the bottom-tab
// destinations plus Settings. Kept as a side drawer for tablets.
class _AppDrawer extends StatelessWidget {
  const _AppDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: AppColors.info,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'StudyBro',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Consumer<ProfileProvider>(
                        builder: (_, profile, __) => Text(
                                          profile.profile.name,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _buildDrawerItem(
              context,
              icon: Icons.calendar_today_outlined,
              title: 'Exam Routine',
              onTap: () {
                Navigator.pop(context);
                context.go('/exams');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.task_outlined,
              title: 'Tasks',
              onTap: () {
                Navigator.pop(context);
                context.go('/tasks');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.schedule_outlined,
              title: 'Schedule',
              onTap: () {
                Navigator.pop(context);
                context.go('/schedule');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.note_outlined,
              title: 'Notes',
              onTap: () {
                Navigator.pop(context);
                context.go('/notes');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.ios_share,
              title: 'Export & Reports',
              onTap: () {
                Navigator.pop(context);
                context.go('/export');
              },
            ),
            const Spacer(),
            const Divider(height: 1),
            _buildDrawerItem(
              context,
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () {
                Navigator.pop(context);
                context.go('/settings');
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: enabled ? Colors.white70 : AppColors.textDisabled,
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: enabled ? Colors.white : AppColors.textDisabled,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textTertiary,
              ),
            )
          : null,
      onTap: onTap,
    );
  }
}
