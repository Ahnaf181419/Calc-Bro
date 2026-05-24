import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Course list tile with grade-coloured left box, title, code,
// credits, effective points, clearance badge, and a three-dot
// menu (edit / toggle clearance / delete).
class CourseTile extends StatelessWidget {
  final Course course;
  final Map<String, double> gradingScale;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleClearance;

  const CourseTile({
    super.key,
    required this.course,
    required this.gradingScale,
    this.onEdit,
    this.onDelete,
    this.onToggleClearance,
  });

  @override
  Widget build(BuildContext context) {
    final effectivePoints = course.effectivePoints(gradingScale);
    final gradeColor = AppColors.gradeColor(effectivePoints);

    return GestureDetector(
      onTap: onEdit,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.glassBorder,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: gradeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: gradeColor.withValues(alpha: 0.2),
                  width: 0.5,
                ),
              ),
              child: Center(
                child: Text(
                  course.gradeLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: gradeColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          course.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (course.clearanceMode)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.orange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: AppColors.orange.withValues(alpha: 0.2),
                              width: 0.5,
                            ),
                          ),
                          child: const Text(
                            'CLR',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: AppColors.orange,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (course.code.isNotEmpty) ...[
                        Text(
                          course.code,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textTertiary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        _dot(),
                      ],
                      Text(
                        '${course.credits} cr',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                        ),
                      ),
                      _dot(),
                      Text(
                        '${effectivePoints.toStringAsFixed(2)} pts',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              icon: Icon(Icons.more_horiz,
                  color: AppColors.textTertiary, size: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side:
                    const BorderSide(color: AppColors.glassBorder, width: 0.5),
              ),
              color: AppColors.surfaceElevated,
              onSelected: (value) {
                switch (value) {
                  case 'edit':
                    onEdit?.call();
                  case 'clearance':
                    onToggleClearance?.call();
                  case 'delete':
                    onDelete?.call();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      const Icon(Icons.edit_outlined,
                          size: 18, color: Colors.white54),
                      const SizedBox(width: 12),
                      Text('Edit',
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8))),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'clearance',
                  child: Row(
                    children: [
                      Icon(
                        course.clearanceMode
                            ? Icons.toggle_on
                            : Icons.toggle_off,
                        size: 18,
                        color: Colors.white54,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        course.clearanceMode
                            ? 'Disable Clearance'
                            : 'Enable Clearance',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8)),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      const Icon(Icons.delete_outline,
                          size: 18, color: AppColors.destructive),
                      const SizedBox(width: 12),
                      Text('Delete',
                          style: TextStyle(
                              color:
                                  AppColors.destructive.withValues(alpha: 0.8))),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot() {
    return Container(
      width: 3,
      height: 3,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: const BoxDecoration(
        color: AppColors.textTertiary,
        shape: BoxShape.circle,
      ),
    );
  }
}
