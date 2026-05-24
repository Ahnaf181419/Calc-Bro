import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/task.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Create/edit dialog for tasks. Includes title, description, course
// code, type/priority dropdowns, due date/time pickers, tags, and
// a dynamic subtask list with a bottom-sheet adder.
class TaskDialog extends StatefulWidget {
  final TaskItem? task;
  final Function(TaskItem) onSave;

  const TaskDialog({
    super.key,
    this.task,
    required this.onSave,
  });

  @override
  State<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<TaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _courseCodeController;
  late TextEditingController _tagsController;
  late TaskPriority _selectedPriority;
  late TaskType _selectedType;
  DateTime? _selectedDueDate;
  TimeOfDay? _selectedDueTime;
  final List<Subtask> _subtasks = [];
  final _subtaskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController =
        TextEditingController(text: widget.task?.description ?? '');
    _courseCodeController =
        TextEditingController(text: widget.task?.courseCode ?? '');
    _tagsController =
        TextEditingController(text: widget.task?.tags.join(', ') ?? '');
    _selectedPriority = widget.task?.priority ?? TaskPriority.medium;
    _selectedType = widget.task?.type ?? TaskType.assignment;
    _selectedDueDate = widget.task?.dueDate;
    if (widget.task?.dueTimeMinutes != null) {
      _selectedDueTime = TimeOfDay(
        hour: widget.task!.dueTimeMinutes! ~/ 60,
        minute: widget.task!.dueTimeMinutes! % 60,
      );
    }
    if (widget.task?.subtasks.isNotEmpty ?? false) {
      _subtasks.addAll(widget.task!.subtasks);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _courseCodeController.dispose();
    _tagsController.dispose();
    _subtaskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Text(
                      isEditing ? 'Edit Task' : 'Add Task',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHigh,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.close,
                            size: 18, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'e.g., Physics Lab Report',
                    prefixIcon:
                        Icon(Icons.edit_outlined, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _descriptionController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Description (Optional)',
                    hintText: 'Add details...',
                    prefixIcon:
                        Icon(Icons.notes, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 2,
                  minLines: 1,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _courseCodeController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Course Code (Optional)',
                    hintText: 'e.g., PHY 101',
                    prefixIcon:
                        Icon(Icons.tag, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.characters,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<TaskType>(
                        initialValue: _selectedType,
                        style: const TextStyle(color: Colors.white),
                        dropdownColor: AppColors.surfaceElevated,
                        decoration: const InputDecoration(
                          labelText: 'Type',
                          prefixIcon: Icon(Icons.category_outlined,
                              color: AppColors.textTertiary),
                        ),
                        items: TaskType.values.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(
                              _typeLabel(type),
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedType = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<TaskPriority>(
                        initialValue: _selectedPriority,
                        style: const TextStyle(color: Colors.white),
                        dropdownColor: AppColors.surfaceElevated,
                        decoration: const InputDecoration(
                          labelText: 'Priority',
                          prefixIcon: Icon(Icons.flag_outlined,
                              color: AppColors.textTertiary),
                        ),
                        items: TaskPriority.values.map((p) {
                          return DropdownMenuItem(
                            value: p,
                            child: Text(
                              _priorityLabel(p),
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedPriority = value);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickDate,
                        child: AbsorbPointer(
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Due Date',
                              prefixIcon: const Icon(
                                  Icons.calendar_today_outlined,
                                  color: AppColors.textTertiary),
                              hintText: _selectedDueDate != null
                                  ? _formatDate(_selectedDueDate!)
                                  : 'Select date',
                              hintStyle: TextStyle(
                                color: _selectedDueDate != null
                                    ? Colors.white
                                    : AppColors.textTertiary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickTime,
                        child: AbsorbPointer(
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Due Time',
                              prefixIcon: const Icon(Icons.access_time,
                                  color: AppColors.textTertiary),
                              hintText: _selectedDueTime != null
                                  ? _formatTime(_selectedDueTime!)
                                  : 'Select time',
                              hintStyle: TextStyle(
                                color: _selectedDueTime != null
                                    ? Colors.white
                                    : AppColors.textTertiary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _tagsController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Tags (comma-separated)',
                    hintText: 'e.g., urgent, draft',
                    prefixIcon:
                        Icon(Icons.label_outline, color: AppColors.textTertiary),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Text(
                      'Subtasks',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: _addSubtask,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.info.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '+ Add',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.info,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_subtasks.isNotEmpty)
                  ..._subtasks.asMap().entries.map((entry) {
                    final index = entry.key;
                    final subtask = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              subtask.title,
                              style: TextStyle(
                                fontSize: 13,
                                color: subtask.isCompleted
                                    ? AppColors.textTertiary
                                    : AppColors.textSecondary,
                                decoration: subtask.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                setState(() => _subtasks.removeAt(index)),
                            child: const Icon(Icons.close,
                                size: 16, color: AppColors.textTertiary),
                          ),
                        ],
                      ),
                    );
                  }),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveTask,
                        child: Text(isEditing ? 'Update' : 'Add Task'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _addSubtask() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Add Subtask',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _subtaskController,
                style: const TextStyle(color: Colors.white),
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Subtask title',
                  hintText: 'e.g., Write introduction',
                ),
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => _confirmSubtask(context),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _confirmSubtask(context),
                child: const Text('Add Subtask'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _confirmSubtask(BuildContext sheetContext) {
    final text = _subtaskController.text.trim();
    if (text.isNotEmpty) {
      setState(() => _subtasks.add(Subtask(title: text)));
      _subtaskController.clear();
    }
    Navigator.of(sheetContext).pop();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(data: AppTheme.darkTheme, child: child!);
      },
    );
    if (picked != null) setState(() => _selectedDueDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedDueTime ?? const TimeOfDay(hour: 23, minute: 59),
      builder: (context, child) {
        return Theme(data: AppTheme.darkTheme, child: child!);
      },
    );
    if (picked != null) setState(() => _selectedDueTime = picked);
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final tags = _tagsController.text
          .split(',')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toList();

      int? dueTimeMinutes;
      if (_selectedDueTime != null) {
        dueTimeMinutes =
            _selectedDueTime!.hour * 60 + _selectedDueTime!.minute;
      }

      final task = TaskItem(
        id: widget.task?.id,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isNotEmpty
            ? _descriptionController.text.trim()
            : null,
        courseCode: _courseCodeController.text.trim().isNotEmpty
            ? _courseCodeController.text.trim()
            : null,
        dueDate: _selectedDueDate,
        dueTimeMinutes: dueTimeMinutes,
        priority: _selectedPriority,
        status: widget.task?.status ?? TaskStatus.pending,
        type: _selectedType,
        tags: tags,
        subtasks: _subtasks,
        createdAt: widget.task?.createdAt,
        completedAt: widget.task?.completedAt,
      );

      widget.onSave(task);
      Navigator.of(context).pop();
    }
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[dt.month]} ${dt.day}, ${dt.year}';
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hour == 0 ? 12 : (t.hour > 12 ? t.hour - 12 : t.hour);
    final ampm = t.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${t.minute.toString().padLeft(2, '0')} $ampm';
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
}
