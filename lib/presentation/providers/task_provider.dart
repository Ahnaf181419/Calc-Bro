import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/data/repositories/task_repository.dart';

// ChangeNotifier provider for task management.
// Handles CRUD, subtask toggling, and completion/pending transitions.
class TaskProvider extends ChangeNotifier {
  final TaskRepository _repository;

  List<TaskItem> _tasks = [];
  bool _isLoading = true;
  String? _error;
  final Completer<void> _initCompleter = Completer<void>();

  List<TaskItem> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Future<void> get initialized => _initCompleter.future;

  List<TaskItem> get pendingTasks => _repository.getPendingTasks();
  List<TaskItem> get completedTasks => _repository.getCompletedTasks();
  List<TaskItem> get overdueTasks => _repository.getOverdueTasks();
  List<TaskItem> get upcomingTasks => _repository.getUpcomingTasks(limit: 5);

  double get completionRate {
    if (_tasks.isEmpty) return 0.0;
    final completed = _tasks.where((t) => t.isCompleted).length;
    return completed / _tasks.length;
  }

  List<TaskItem> tasksByCourse(String code) =>
      _repository.getTasksByCourse(code);

  TaskProvider({
    required TaskRepository repository,
  }) : _repository = repository {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
      _tasks = _repository.tasks.toList();
    } catch (e) {
      _error = 'Failed to load tasks.';
    } finally {
      _isLoading = false;
      _initCompleter.complete();
      notifyListeners();
    }
  }

  TaskItem? getTaskById(String id) => _repository.getTaskById(id);

  Future<void> addTask(TaskItem task) async {
    try {
      await _repository.addTask(task);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to add task.';
      notifyListeners();
    }
  }

  Future<void> updateTask(TaskItem task) async {
    try {
      await _repository.updateTask(task);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to update task.';
      notifyListeners();
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      await _repository.deleteTask(id);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to delete task.';
      notifyListeners();
    }
  }

  Future<void> toggleSubtask(String taskId, String subtaskId) async {
    try {
      final task = _repository.getTaskById(taskId);
      if (task == null) return;
      final updatedSubtasks = task.subtasks.map((s) {
        if (s.id == subtaskId) return s.copyWith(isCompleted: !s.isCompleted);
        return s;
      }).toList();
      await _repository.updateTask(task.copyWith(subtasks: updatedSubtasks));
      _refreshState();
    } catch (e) {
      _error = 'Failed to update subtask.';
      notifyListeners();
    }
  }

  Future<void> markCompleted(String id) async {
    try {
      final task = _repository.getTaskById(id);
      if (task == null) return;
      await _repository.updateTask(
        task.copyWith(
          status: TaskStatus.completed,
          completedAt: DateTime.now(),
        ),
      );
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to mark task as completed.';
      notifyListeners();
    }
  }

  Future<void> markPending(String id) async {
    try {
      final task = _repository.getTaskById(id);
      if (task == null) return;
      await _repository.updateTask(
        task.copyWith(
          status: TaskStatus.pending,
          completedAt: null,
        ),
      );
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to mark task as pending.';
      notifyListeners();
    }
  }

  void _refreshState() {
    _tasks = _repository.tasks.toList();
    notifyListeners();
  }
}
