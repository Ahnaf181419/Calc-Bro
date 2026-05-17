import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_type_chip.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_countdown_widget.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_dialog.dart';
import 'package:calc_bro/presentation/widgets/exam/study_progress_bar.dart';
import 'package:calc_bro/presentation/widgets/exam/syllabus_editor.dart';
import 'package:calc_bro/theme/app_theme.dart';

class ExamDetailScreen extends StatelessWidget {
  final String examId;

  const ExamDetailScreen({super.key, required this.examId});

  @override
  Widget build(BuildContext context) {
    return Consumer<ExamProvider>(
      builder: (context, provider, _) {
        final exam = provider.getExamById(examId);
        if (exam == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(
              child: Text('Exam not found', style: TextStyle(color: AppColors.textSecondary)),
            ),
          );
        }

        final examType = provider.getExamTypeById(exam.examTypeId);
        final daysLeft = provider.getDaysUntilExam(exam);

        return Scaffold(
          appBar: AppBar(
            actions: [
              PopupMenuButton<String>(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.glassMedium,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.glassBorder, width: 0.5),
                  ),
                  child: const Icon(Icons.more_horiz, color: Colors.white54, size: 20),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
                ),
                color: AppColors.surfaceElevated,
                onSelected: (value) async {
                  if (value == 'edit') {
                    showDialog(
                      context: context,
                      builder: (_) => ExamDialog(
                        exam: exam,
                        examTypes: provider.examTypes,
                        onSave: (updated) => provider.updateExam(updated),
                      ),
                    );
                  } else if (value == 'complete') {
                    await provider.markExamCompleted(examId);
                    if (context.mounted) Navigator.of(context).pop();
                  } else if (value == 'delete') {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: AppColors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
                        ),
                        title: const Text('Delete Exam', style: TextStyle(color: Colors.white)),
                        content: Text(
                          'Delete "${exam.title}"? This cannot be undone.',
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true && context.mounted) {
                      await provider.deleteExam(examId);
                      if (context.mounted) Navigator.of(context).pop();
                    }
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined, size: 18, color: Colors.white54),
                        SizedBox(width: 12),
                        Text('Edit Exam', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  if (!exam.isCompleted)
                    const PopupMenuItem(
                      value: 'complete',
                      child: Row(
                        children: [
                          Icon(Icons.check_circle_outline, size: 18, color: AppColors.success),
                          SizedBox(width: 12),
                          Text('Mark Complete', style: TextStyle(color: AppColors.success)),
                        ],
                      ),
                    ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline, size: 18, color: AppColors.destructive),
                        SizedBox(width: 12),
                        Text('Delete', style: TextStyle(color: AppColors.destructive)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoCard(exam, examType),
                const SizedBox(height: 16),
                ExamCountdownWidget(
                  daysLeft: daysLeft,
                  isCompleted: exam.isCompleted,
                ),
                if (exam.syllabus.topics.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Text(
                        'Study Progress',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      StudyProgressBar(
                        progress: exam.syllabus.progressPercentage,
                        studiedTopics: exam.syllabus.studiedTopics,
                        totalTopics: exam.syllabus.totalTopics,
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                SyllabusEditor(
                  syllabus: exam.syllabus,
                  onToggleStudied: (topicId) =>
                      provider.toggleTopicStudied(examId, topicId),
                  onTogglePriority: (topicId) =>
                      provider.toggleTopicPriority(examId, topicId),
                  onAddTopic: (topic) => provider.addTopic(examId, topic),
                  onRemoveTopic: (topicId) =>
                      provider.removeTopic(examId, topicId),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoCard(dynamic exam, dynamic examType) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.glassMedium,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (examType?.color ?? Colors.white).withValues(alpha: 0.15),
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExamTypeChip(type: examType),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            exam.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          if (exam.courseCode != null && exam.courseCode!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              exam.courseCode!,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 16),
          _buildInfoRow(Icons.calendar_today_outlined, _formatDate(exam.dateTime)),
          const SizedBox(height: 10),
          _buildInfoRow(Icons.access_time,
              '${_formatTime(exam.dateTime)} (${(exam.durationMinutes / 60).toStringAsFixed(exam.durationMinutes % 60 == 0 ? 0 : 1)}h)'),
          if (exam.venue.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.location_on_outlined, exam.venue),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textTertiary),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return '${days[dt.weekday - 1]}, ${months[dt.month]} ${dt.day}, ${dt.year}';
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour == 0 ? 12 : (dt.hour > 12 ? dt.hour - 12 : dt.hour);
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${dt.minute.toString().padLeft(2, '0')} $ampm';
  }
}
