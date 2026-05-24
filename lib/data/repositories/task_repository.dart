import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for task items (assignments, homework, projects, etc.).
// Provides filtered queries: pending, overdue, upcoming, by course, completed.
class TaskRepository {
  final StorageService _storageService;
  List<TaskItem> _tasks = [];

  TaskRepository({required StorageService storageService})
      : _storageService = storageService;

  List<TaskItem> get tasks => List.unmodifiable(_tasks);

  TaskItem? getTaskById(String id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  List<TaskItem> getPendingTasks() {
    return _tasks
        .where((t) => t.status != TaskStatus.completed)
        .toList()
      ..sort((a, b) {
        final aDate = a.dueDate ?? DateTime(2099);
        final bDate = b.dueDate ?? DateTime(2099);
        return aDate.compareTo(bDate);
      });
  }

  List<TaskItem> getOverdueTasks() {
    return _tasks.where((t) => t.isOverdue).toList()
      ..sort((a, b) {
        final aDate = a.dueDate ?? DateTime(2099);
        final bDate = b.dueDate ?? DateTime(2099);
        return aDate.compareTo(bDate);
      });
  }

  List<TaskItem> getTasksByCourse(String courseCode) {
    return _tasks
        .where((t) =>
            t.courseCode?.toLowerCase() == courseCode.toLowerCase())
        .toList()
      ..sort((a, b) {
        final aDate = a.dueDate ?? DateTime(2099);
        final bDate = b.dueDate ?? DateTime(2099);
        return aDate.compareTo(bDate);
      });
  }

  // Returns the next N upcoming (non-completed, due today or later) tasks.
  // Sorted by due date, then by priority (highest first).
  List<TaskItem> getUpcomingTasks({int limit = 5}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _tasks
        .where((t) =>
            t.status != TaskStatus.completed &&
            t.dueDate != null &&
            !DateTime(t.dueDate!.year, t.dueDate!.month, t.dueDate!.day)
                .isBefore(today))
        .toList()
      ..sort((a, b) {
        final cmp = a.dueDate!.compareTo(b.dueDate!);
        if (cmp != 0) return cmp;
        return b.priority.index.compareTo(a.priority.index);
      });
  }

  List<TaskItem> getCompletedTasks() {
    return _tasks.where((t) => t.isCompleted).toList()
      ..sort((a, b) {
        if (a.completedAt != null && b.completedAt != null) {
          return b.completedAt!.compareTo(a.completedAt!);
        }
        return b.createdAt.compareTo(a.createdAt);
      });
  }

  Future<void> loadData() async {
    _tasks = await _storageService.loadTasks();
  }

  Future<void> addTask(TaskItem task) async {
    _tasks.add(task);
    await _saveTasks();
  }

  Future<void> updateTask(TaskItem task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      await _saveTasks();
    }
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
    await _saveTasks();
  }

  Future<void> _saveTasks() async {
    await _storageService.saveTasks(_tasks);
  }
}
