import 'package:uuid/uuid.dart';

enum TaskPriority { low, medium, high, urgent }
enum TaskStatus { pending, inProgress, completed }
enum TaskType { assignment, homework, project, reading, lab, custom }

// A smaller step within a TaskItem that can be checked off independently.
class Subtask {
  final String id;
  final String title;
  final bool isCompleted;

  Subtask({
    String? id,
    required this.title,
    this.isCompleted = false,
  }) : id = id ?? const Uuid().v4();

  Subtask copyWith({
    String? title,
    bool? isCompleted,
  }) {
    return Subtask(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
    };
  }

  factory Subtask.fromJson(Map<String, dynamic> json) {
    return Subtask(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Subtask &&
        other.id == id &&
        other.title == title &&
        other.isCompleted == isCompleted;
  }

  @override
  int get hashCode => Object.hash(id, title, isCompleted);
}

// A task with optional due date, subtasks, priority, and course association.
// Used in the task manager for tracking assignments, homework, projects, etc.
class TaskItem {
  final String id;
  final String title;
  final String? description;
  final String? courseCode;
  final DateTime? dueDate;
  final int? dueTimeMinutes; // Time-of-day for the due date, in minutes from midnight.
  final TaskPriority priority;
  final TaskStatus status;
  final TaskType type;
  final List<String> tags;
  final List<Subtask> subtasks;
  final DateTime createdAt;
  final DateTime? completedAt;

  TaskItem({
    String? id,
    required this.title,
    this.description,
    this.courseCode,
    this.dueDate,
    this.dueTimeMinutes,
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.pending,
    this.type = TaskType.assignment,
    this.tags = const [],
    this.subtasks = const [],
    DateTime? createdAt,
    this.completedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  bool get isCompleted => status == TaskStatus.completed;

  // True if the due date has passed and the task is not yet completed.
  // Accounts for both full-day and specific-time deadlines.
  bool get isOverdue {
    if (dueDate == null || isCompleted) return false;
    final now = DateTime.now();
    final due = dueDate!;
    if (dueTimeMinutes != null) {
      final dueDateTime = DateTime(
        due.year, due.month, due.day,
        dueTimeMinutes! ~/ 60, dueTimeMinutes! % 60,
      );
      return dueDateTime.isBefore(now);
    }
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(due.year, due.month, due.day);
    return dueDay.isBefore(today);
  }

  // Fraction of subtasks completed (0.0 to 1.0).
  double get subtaskProgress {
    if (subtasks.isEmpty) return 0.0;
    final completed = subtasks.where((s) => s.isCompleted).length;
    return completed / subtasks.length;
  }

  int get completedSubtaskCount =>
      subtasks.where((s) => s.isCompleted).length;

  TaskItem copyWith({
    String? title,
    String? description,
    String? courseCode,
    DateTime? dueDate,
    int? dueTimeMinutes,
    TaskPriority? priority,
    TaskStatus? status,
    TaskType? type,
    List<String>? tags,
    List<Subtask>? subtasks,
    DateTime? completedAt,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      courseCode: courseCode ?? this.courseCode,
      dueDate: dueDate ?? this.dueDate,
      dueTimeMinutes: dueTimeMinutes ?? this.dueTimeMinutes,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      type: type ?? this.type,
      tags: tags ?? this.tags,
      subtasks: subtasks ?? this.subtasks,
      createdAt: createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskItem &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.courseCode == courseCode &&
        other.dueDate == dueDate &&
        other.dueTimeMinutes == dueTimeMinutes &&
        other.priority == priority &&
        other.status == status &&
        other.type == type &&
        _listEquals(other.tags, tags) &&
        _listEquals(other.subtasks, subtasks) &&
        other.completedAt == completedAt;
  }

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        description,
        courseCode,
        dueDate,
        dueTimeMinutes,
        priority,
        status,
        type,
        Object.hashAll(tags),
        Object.hashAll(subtasks),
        completedAt,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'courseCode': courseCode,
      'dueDate': dueDate?.toIso8601String(),
      'dueTimeMinutes': dueTimeMinutes,
      'priority': priority.index,
      'status': status.index,
      'type': type.index,
      'tags': tags,
      'subtasks': subtasks.map((s) => s.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    return TaskItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      courseCode: json['courseCode'] as String?,
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      dueTimeMinutes: json['dueTimeMinutes'] as int?,
      priority: TaskPriority.values[json['priority'] as int? ?? 1],
      status: TaskStatus.values[json['status'] as int? ?? 0],
      type: TaskType.values[json['type'] as int? ?? 0],
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      subtasks: (json['subtasks'] as List<dynamic>?)
              ?.map((e) => Subtask.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }
}
