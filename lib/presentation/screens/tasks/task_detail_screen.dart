import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/presentation/providers/task_provider.dart';
import 'package:calc_bro/presentation/screens/tasks/task_dialog.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Full task detail: info card (status, priority, dates, overdue),
// description, subtask list with progress bar, tags, and a
// popup menu for edit/mark-complete/reopen/delete actions.
class TaskDetailScreen extends StatelessWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, provider, _) {
        final task = provider.getTaskById(taskId);
        if (task == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(
              child: Text('Task not found',
                  style: TextStyle(color: AppColors.textSecondary)),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            actions: [
              PopupMenuButton<String>(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.glassMedium,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: AppColors.glassBorder, width: 0.5),
                  ),
                  child: const Icon(Icons.more_horiz,
                      color: Colors.white54, size: 20),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(
                      color: AppColors.glassBorder, width: 0.5),
                ),
                color: AppColors.surfaceElevated,
                onSelected: (value) async {
                  if (value == 'edit') {
                    showDialog(
                      context: context,
                      builder: (_) => TaskDialog(
                        task: task,
                        onSave: (t) => provider.updateTask(t),
                      ),
                    );
                  } else if (value == 'complete') {
                    await provider.markCompleted(taskId);
                    if (context.mounted) Navigator.of(context).pop();
                  } else if (value == 'reopen') {
                    await provider.markPending(taskId);
                  } else if (value == 'delete') {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: AppColors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(
                              color: AppColors.glassBorder, width: 0.5),
                        ),
                        title: const Text('Delete Task',
                            style: TextStyle(color: Colors.white)),
                        content: Text(
                          'Delete "${task.title}"? This cannot be undone.',
                          style: const TextStyle(
                              color: AppColors.textSecondary),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pop(false),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pop(true),
                            style: TextButton.styleFrom(
                                foregroundColor: AppColors.destructive),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true && context.mounted) {
                      await provider.deleteTask(taskId);
                      if (context.mounted) Navigator.of(context).pop();
                    }
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined,
                            size: 18, color: Colors.white54),
                        SizedBox(width: 12),
                        Text('Edit Task',
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  if (!task.isCompleted)
                    const PopupMenuItem(
                      value: 'complete',
                      child: Row(
                        children: [
                          Icon(Icons.check_circle_outline,
                              size: 18, color: AppColors.success),
                          SizedBox(width: 12),
                          Text('Mark Complete',
                              style: TextStyle(color: AppColors.success)),
                        ],
                      ),
                    ),
                  if (task.isCompleted)
                    const PopupMenuItem(
                      value: 'reopen',
                      child: Row(
                        children: [
                          Icon(Icons.replay,
                              size: 18, color: AppColors.info),
                          SizedBox(width: 12),
                          Text('Reopen Task',
                              style: TextStyle(color: AppColors.info)),
                        ],
                      ),
                    ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline,
                            size: 18, color: AppColors.destructive),
                        SizedBox(width: 12),
                        Text('Delete',
                            style:
                                TextStyle(color: AppColors.destructive)),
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
                _buildInfoCard(task),
                if (task.description != null &&
                    task.description!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _buildDescriptionCard(task),
                ],
                if (task.subtasks.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _buildSubtaskSection(task, provider),
                ],
                if (task.tags.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _buildTagsSection(task),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoCard(TaskItem task) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.glassMedium,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _priorityColor(task.priority).withValues(alpha: 0.15),
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildStatusBadge(task.status),
              const Spacer(),
              _buildPriorityBadge(task.priority),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            task.title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color:
                  task.isCompleted ? AppColors.textTertiary : Colors.white,
              decoration:
                  task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          if (task.courseCode != null &&
              task.courseCode!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              task.courseCode!,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 16),
          _buildInfoRow(Icons.category_outlined, _typeLabel(task.type)),
          const SizedBox(height: 10),
          _buildInfoRow(Icons.flag_outlined, _priorityLabel(task.priority)),
          if (task.dueDate != null) ...[
            const SizedBox(height: 10),
            _buildInfoRow(
                Icons.calendar_today_outlined, _formatDate(task.dueDate!)),
            if (task.dueTimeMinutes != null) ...[
              const SizedBox(height: 10),
              _buildInfoRow(
                  Icons.access_time, _formatTime(task.dueTimeMinutes!)),
            ],
          ],
          if (task.isOverdue)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 16, color: AppColors.destructive),
                  const SizedBox(width: 8),
                  Text(
                    'Overdue',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.destructive,
                    ),
                  ),
                ],
              ),
            ),
          if (task.completedAt != null) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.check_circle_outline,
                'Completed ${_formatDate(task.completedAt!)}'),
          ],
        ],
      ),
    );
  }

  Widget _buildDescriptionCard(TaskItem task) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.glassMedium,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Description',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            task.description!,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.white,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubtaskSection(TaskItem task, TaskProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Subtasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            Text(
              '${task.completedSubtaskCount}/${task.subtasks.length}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: 60,
                height: 5,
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
        ),
        const SizedBox(height: 12),
        ...task.subtasks.map((subtask) => Container(
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.glassBorder, width: 0.5),
              ),
              child: ListTile(
                dense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                leading: GestureDetector(
                  onTap: () =>
                      provider.toggleSubtask(task.id, subtask.id),
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: subtask.isCompleted
                          ? AppColors.success
                          : Colors.transparent,
                      border: Border.all(
                        color: subtask.isCompleted
                            ? AppColors.success
                            : AppColors.textTertiary,
                        width: 1.5,
                      ),
                    ),
                    child: subtask.isCompleted
                        ? const Icon(Icons.check, size: 14, color: Colors.black)
                        : null,
                  ),
                ),
                title: Text(
                  subtask.title,
                  style: TextStyle(
                    fontSize: 14,
                    color: subtask.isCompleted
                        ? AppColors.textTertiary
                        : Colors.white,
                    decoration: subtask.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildTagsSection(TaskItem task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tags',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: task.tags.map((tag) => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(8),
                  border:
                      Border.all(color: AppColors.glassBorder, width: 0.5),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              )).toList(),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(TaskStatus status) {
    Color color;
    String label;
    switch (status) {
      case TaskStatus.pending:
        color = AppColors.textSecondary;
        label = 'Pending';
      case TaskStatus.inProgress:
        color = AppColors.info;
        label = 'In Progress';
      case TaskStatus.completed:
        color = AppColors.success;
        label = 'Completed';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildPriorityBadge(TaskPriority priority) {
    final color = _priorityColor(priority);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        _priorityLabel(priority),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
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

  Color _priorityColor(TaskPriority priority) {
    switch (priority) {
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

  String _priorityLabel(TaskPriority p) {
    switch (p) {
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

  String _typeLabel(TaskType type) {
    switch (type) {
      case TaskType.assignment:
        return 'Assignment';
      case TaskType.homework:
        return 'Homework';
      case TaskType.project:
        return 'Project';
      case TaskType.reading:
        return 'Reading';
      case TaskType.lab:
        return 'Lab';
      case TaskType.custom:
        return 'Custom';
    }
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[dt.month]} ${dt.day}, ${dt.year}';
  }

  String _formatTime(int minutes) {
    final hour = minutes ~/ 60;
    final min = minutes % 60;
    final h = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final ampm = hour >= 12 ? 'PM' : 'AM';
    return '$h:${min.toString().padLeft(2, '0')} $ampm';
  }
}
