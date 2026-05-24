import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Single task row: priority-left-border, type icon, course code,
// title, due date/time, subtask progress, and swipe gestures
// (left = mark complete, right = delete).
class TaskTile extends StatelessWidget {
  final TaskItem task;
  final VoidCallback? onTap;
  final VoidCallback? onComplete;
  final VoidCallback? onDelete;

  const TaskTile({
    super.key,
    required this.task,
    this.onTap,
    this.onComplete,
    this.onDelete,
  });

  Color get _priorityColor {
    switch (task.priority) {
      case TaskPriority.low:
        return AppColors.info;
      case TaskPriority.medium:
        return AppColors.warning;
      case TaskPriority.high:
        return AppColors.orange;
      case TaskPriority.urgent:
        return AppColors.destructive;
    }
  }

  IconData get _typeIcon {
    switch (task.type) {
      case TaskType.assignment:
        return Icons.assignment;
      case TaskType.homework:
        return Icons.edit_note;
      case TaskType.project:
        return Icons.folder;
      case TaskType.reading:
        return Icons.menu_book;
      case TaskType.lab:
        return Icons.science;
      case TaskType.custom:
        return Icons.label;
    }
  }

  String get _priorityLabel {
    switch (task.priority) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
      case TaskPriority.urgent:
        return 'Urgent';
    }
  }

  String _formatDueDate(DateTime? date) {
    if (date == null) return '';
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month]} ${date.day}';
  }

  String _formatDueTime(int? minutes) {
    if (minutes == null) return '';
    final hour = minutes ~/ 60;
    final min = minutes % 60;
    final h = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final ampm = hour >= 12 ? 'PM' : 'AM';
    return '$h:${min.toString().padLeft(2, '0')} $ampm';
  }

  int _daysUntilDue(DateTime? date) {
    if (date == null) return 999;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(date.year, date.month, date.day);
    return due.difference(today).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = _daysUntilDue(task.dueDate);

    return Dismissible(
      key: ValueKey(task.id),
      direction: task.isCompleted
          ? DismissDirection.endToStart
          : DismissDirection.horizontal,
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.success.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.check_circle_outline,
            color: AppColors.success, size: 28),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.destructive.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.delete_outline,
            color: AppColors.destructive, size: 28),
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onComplete?.call();
          return false;
        } else {
          onDelete?.call();
          return false;
        }
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border(
                left: BorderSide(color: _priorityColor, width: 3),
              ),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(_typeIcon, size: 16, color: AppColors.textTertiary),
                    const SizedBox(width: 8),
                    if (task.courseCode != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.info.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          task.courseCode!,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.info,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _priorityColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _priorityLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: _priorityColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: task.isCompleted
                        ? AppColors.textTertiary
                        : Colors.white,
                    decoration:
                        task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (task.dueDate != null) ...[
                      Icon(Icons.calendar_today_outlined,
                          size: 12, color: _getDueDateColor(daysLeft)),
                      const SizedBox(width: 4),
                      Text(
                        _formatDueDate(task.dueDate),
                        style: TextStyle(
                          fontSize: 11,
                          color: _getDueDateColor(daysLeft),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (task.dueTimeMinutes != null) ...[
                        const SizedBox(width: 6),
                        Icon(Icons.access_time,
                            size: 12, color: AppColors.textTertiary),
                        const SizedBox(width: 3),
                        Text(
                          _formatDueTime(task.dueTimeMinutes),
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ],
                    const Spacer(),
                    if (task.subtasks.isNotEmpty) ...[
                      Text(
                        '${task.completedSubtaskCount}/${task.subtasks.length}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: SizedBox(
                          width: 40,
                          height: 4,
                          child: LinearProgressIndicator(
                            value: task.subtaskProgress,
                            backgroundColor: AppColors.surfaceHigh,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              task.subtaskProgress == 1.0
                                  ? AppColors.success
                                  : AppColors.info,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getDueDateColor(int daysLeft) {
    if (task.isCompleted) return AppColors.textTertiary;
    if (daysLeft < 0) return AppColors.destructive;
    if (daysLeft == 0) return AppColors.orange;
    if (daysLeft <= 2) return AppColors.warning;
    return AppColors.textSecondary;
  }
}
