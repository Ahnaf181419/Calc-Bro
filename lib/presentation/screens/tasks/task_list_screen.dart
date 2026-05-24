import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/presentation/providers/task_provider.dart';
import 'package:calc_bro/presentation/widgets/task/task_tile.dart';
import 'package:calc_bro/presentation/screens/tasks/task_dialog.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Filterable, sortable task list with status chips (All / Pending /
// In Progress / Completed) and an optional sort-toggle (Due Date / Priority).
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  TaskStatus? _statusFilter;
  bool _sortByPriority = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Tasks & Assignments'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showTaskDialog(context),
          ),
        ],
      ),
      body: Consumer<TaskProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.info),
            );
          }

          final tasks = _getFilteredTasks(provider);

          return Column(
            children: [
              _buildFilterChips(),
              Expanded(
                child: tasks.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.only(
                            top: 8, bottom: 100),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return TaskTile(
                            task: task,
                            onTap: () =>
                                context.go('/tasks/${task.id}'),
                            onComplete: () =>
                                _handleComplete(provider, task),
                            onDelete: () =>
                                _handleDelete(provider, task),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          _buildChip('All', _statusFilter == null, () {
            setState(() => _statusFilter = null);
          }),
          const SizedBox(width: 8),
          _buildChip('Pending', _statusFilter == TaskStatus.pending, () {
            setState(() => _statusFilter = TaskStatus.pending);
          }),
          const SizedBox(width: 8),
          _buildChip('In Progress', _statusFilter == TaskStatus.inProgress, () {
            setState(() => _statusFilter = TaskStatus.inProgress);
          }),
          const SizedBox(width: 8),
          _buildChip('Completed', _statusFilter == TaskStatus.completed, () {
            setState(() => _statusFilter = TaskStatus.completed);
          }),
          const SizedBox(width: 12),
          _buildChip(
            _sortByPriority ? 'Priority' : 'Due Date',
            _sortByPriority,
            () => setState(() => _sortByPriority = !_sortByPriority),
            isSort: true,
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, bool selected, VoidCallback onTap,
      {bool isSort = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected
              ? Colors.white.withValues(alpha: 0.12)
              : AppColors.glassMedium,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? Colors.white.withValues(alpha: 0.25)
                : AppColors.glassBorder,
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSort)
              Icon(
                Icons.sort,
                size: 14,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
            if (isSort) const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TaskItem> _getFilteredTasks(TaskProvider provider) {
    List<TaskItem> tasks;
    if (_statusFilter == null) {
      tasks = provider.tasks.toList();
    } else {
      tasks = provider.tasks.where((t) => t.status == _statusFilter).toList();
    }

    tasks.sort((a, b) {
      if (_sortByPriority) {
        return b.priority.index.compareTo(a.priority.index);
      }
      final aDate = a.dueDate ?? DateTime(2099);
      final bDate = b.dueDate ?? DateTime(2099);
      return aDate.compareTo(bDate);
    });

    return tasks;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_outlined,
                size: 56, color: AppColors.textTertiary),
            const SizedBox(height: 16),
            const Text(
              'No tasks yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap + to add your first task',
              style: TextStyle(color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }

  void _showTaskDialog(BuildContext context, [TaskItem? task]) {
    showDialog(
      context: context,
      builder: (_) => TaskDialog(
        task: task,
        onSave: (t) {
          if (task != null) {
            context.read<TaskProvider>().updateTask(t);
          } else {
            context.read<TaskProvider>().addTask(t);
          }
        },
      ),
    );
  }

  void _handleComplete(TaskProvider provider, TaskItem task) {
    if (task.isCompleted) {
      provider.markPending(task.id);
    } else {
      provider.markCompleted(task.id);
    }
  }

  void _handleDelete(TaskProvider provider, TaskItem task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title:
            const Text('Delete Task', style: TextStyle(color: Colors.white)),
        content: Text(
          'Delete "${task.title}"? This cannot be undone.',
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
    ).then((confirmed) {
      if (confirmed == true) provider.deleteTask(task.id);
    });
  }
}
