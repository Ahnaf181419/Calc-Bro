import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Semester list tile showing name, course count, credits, GPA,
// and a swipe-to-delete with confirmation dialog.
class SemesterCard extends StatelessWidget {
  final Semester semester;
  final Map<String, double> gradingScale;
  final int? index;
  final VoidCallback? onTap;
  final VoidCallback? onDismissed;
  final VoidCallback? onRestore;

  const SemesterCard({
    super.key,
    required this.semester,
    required this.gradingScale,
    this.index,
    this.onTap,
    this.onDismissed,
    this.onRestore,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(semester.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side:
                  const BorderSide(color: AppColors.glassBorder, width: 0.5),
            ),
            title: const Text(
              'Delete Semester',
              style: TextStyle(color: Colors.white),
            ),
            content: Text(
              'Delete "${semester.name}" and all its courses?',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(
                    foregroundColor: AppColors.destructive),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      onDismissed: (direction) => onDismissed?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.destructive.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.destructive.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
        child: const Icon(Icons.delete_outline,
            color: AppColors.destructive, size: 24),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.glassMedium,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.glassBorder,
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    index != null ? 'S${index! + 1}' : 'S',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      semester.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      semester.isEmpty
                          ? 'No courses added'
                          : '${semester.courses.length} course${semester.courses.length != 1 ? 's' : ''}  •  ${semester.totalCredits(gradingScale).toStringAsFixed(1)} cr',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    semester.isEmpty
                        ? '-'
                        : semester.gpa(gradingScale).toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: semester.isEmpty
                          ? AppColors.textTertiary
                          : AppColors.gradeColor(semester.gpa(gradingScale)),
                    ),
                  ),
                  const Text(
                    'GPA',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textTertiary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right,
                  color: AppColors.textTertiary, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
