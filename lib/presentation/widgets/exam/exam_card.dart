import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/theme/app_theme.dart';
import 'package:calc_bro/presentation/widgets/exam/exam_type_chip.dart';
import 'package:calc_bro/presentation/widgets/exam/study_progress_bar.dart';

// Exam list card with type chip, title, course code, date, time,
// venue, countdown badge (colour-coded urgency), and study
// progress bar.
class ExamCard extends StatelessWidget {
  final Exam exam;
  final ExamType? examType;
  final int daysLeft;
  final VoidCallback? onTap;

  const ExamCard({
    super.key,
    required this.exam,
    this.examType,
    required this.daysLeft,
    this.onTap,
  });

  Color get _countdownColor {
    if (exam.isCompleted) return Colors.white10;
    if (daysLeft < 2) return AppColors.destructive;
    if (daysLeft <= 4) return AppColors.warning;
    if (daysLeft <= 7) return AppColors.success;
    return Colors.white24;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ExamTypeChip(type: examType),
                const Spacer(),
                _buildCountdownBadge(),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              exam.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (exam.courseCode != null && exam.courseCode!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                exam.courseCode!,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 14, color: AppColors.textTertiary),
                const SizedBox(width: 6),
                Text(
                  _formatDate(exam.dateTime),
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: AppColors.textTertiary),
                const SizedBox(width: 6),
                Text(
                  exam.timeRange,
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
            if (exam.venue.isNotEmpty) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 14, color: AppColors.textTertiary),
                  const SizedBox(width: 6),
                  Text(
                    exam.venue,
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
            if (exam.syllabus.topics.isNotEmpty) ...[
              const SizedBox(height: 12),
              StudyProgressBar(
                progress: exam.syllabus.progressPercentage,
                studiedTopics: exam.syllabus.studiedTopics,
                totalTopics: exam.syllabus.totalTopics,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCountdownBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _countdownColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _countdownColor.withValues(alpha: 0.3), width: 0.5),
      ),
      child: Text(
        exam.isCompleted
            ? 'Done'
            : daysLeft == 0
                ? 'Today'
                : '$daysLeft d',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: _countdownColor,
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final dayName = days[dt.weekday - 1];
    return '$dayName, ${months[dt.month]} ${dt.day}';
  }
}
